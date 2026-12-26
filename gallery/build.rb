# Draws every design with trmnlp's own renderer and writes the gallery to dist/gallery.
# Run it with `mise run gallery`, which starts it inside the trmnlp container. Recipes that have not changed
# since they were last drawn are kept, unless named; delete dist/gallery to draw everything.
require "/app/lib/trmnlp/firefox_driver"
require "/app/lib/trmnlp/screenshot"
require "digest"
require "fileutils"
require "json"
require "yaml"
require "zip"

SIZES = [[800, 480], [960, 540], [1872, 1404]]
OUT = "dist/gallery"

rows = File.read("README.md").scan(/^\| \[(.+?)\]\((\S+\/([^\/]+)\.zip)\)\s*\| (.+?)\s*\| (.*?)\s*\|$/)
drawn_from = {}
recipes = rows.sort_by { it[2] }.map do |name, zip, slug, shows, needs|
  files = Zip::File.open("dist/#{slug}.zip") { |built| built.entries.sort_by(&:name).to_h { [it.name, it.get_input_stream.read] } }
  settings = YAML.load(files["src/settings.yml"])
  drawn_from[slug] = Digest::SHA256.hexdigest([*files.flatten, File.binread(__FILE__)].map(&:b).join("\0"))
  styles = settings["custom_fields"].find { it["keyname"] == "style" }["options"].map { it.first }
  { slug:, name:, about: needs.empty? ? shows : "#{shows}. Needs: #{needs}", zip:, styles: }
end
shared = recipes.map { it[:styles] }.reduce(:&)
recipes.select! { ARGV.include?(it[:slug]) } if ARGV.any?

FileUtils.mkdir_p(OUT)
page = File.read("gallery/index.html")
File.write("#{OUT}/index.html", page.sub("__DATA__") { JSON.generate({ recipes:, shared:, sizes: SIZES }).gsub("<", '\u003c') })

# A recipe's folder keeps the hash of what it was drawn from, written once all of it is drawn.
hash_file = ->(slug) { "#{OUT}/#{slug}/.hash" }
if ARGV.empty?
  (Dir.children(OUT) - ["index.html"] - drawn_from.keys).each { FileUtils.rm_r("#{OUT}/#{it}") }
  recipes.reject! { File.exist?(hash_file[it[:slug]]) && File.read(hash_file[it[:slug]]) == drawn_from[it[:slug]] }
end
recipes.each { FileUtils.rm_rf("#{OUT}/#{it[:slug]}") }
puts "Drawing #{recipes.size} of #{drawn_from.size} recipes"

# Runs the block for each item, a few at a time in processes of their own.
def share(items, workers)
  items.each_with_index.group_by { |_, i| i % workers }.each_value { |some| fork { yield some.map(&:first) } }
  abort "Could not build the gallery" unless Process.waitall.all? { |_, status| status.success? }
end

share(recipes, 4) do |some|
  some.each { system("trmnlp", "build", "--quiet", "--dir", "recipes/#{it[:slug]}", exception: true) }
end

# Drawing mostly waits for fonts and photos, so there are more browsers than cores.
share(recipes.product(SIZES).shuffle, 8) do |some|
  driver = TRMNLP::FirefoxDriver.build
  screenshot = TRMNLP::Screenshot.new(pool: nil)
  some.each do |recipe, (width, height)|
    folder = "#{OUT}/#{recipe[:slug]}"
    html = File.read("recipes/#{recipe[:slug]}/_build/full.html")
    FileUtils.mkdir_p(folder)
    recipe[:styles].each do |_, key|
      design = html.sub(/data-style="[^"]*"/, %(data-style="&quot;#{key}&quot;"))
      tries = 0
      begin
        screenshot.show(driver, design, width, height, wait_for: "document.readyState === 'complete'", wait_for_timeout: 20)
      rescue TRMNLP::RenderError, Selenium::WebDriver::Error::WebDriverError, IOError # a photo or font that never arrived, or a browser that died
        raise if (tries += 1) == 3
        driver.quit rescue nil
        driver = TRMNLP::FirefoxDriver.build
        retry
      end
      image = screenshot.capture(driver)
      system("magick", image.path, "-colorspace", "Gray", "-define", "webp:lossless=true",
             "#{folder}/#{key}-#{width}x#{height}.webp", exception: true)
      image.unlink
    end
    puts "Drew #{recipe[:name]} at #{width} × #{height}"
  end
end
recipes.each { File.write(hash_file[it[:slug]], drawn_from[it[:slug]]) }
