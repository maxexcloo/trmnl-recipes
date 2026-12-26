# Draws every design with trmnlp's own renderer and writes the gallery to dist/gallery.
# Run it with `mise run gallery`, which starts it inside the trmnlp container.
require "/app/lib/trmnlp/firefox_driver"
require "/app/lib/trmnlp/screenshot"
require "fileutils"
require "json"
require "yaml"
require "zip"

SIZES = [[800, 480], [960, 540], [1872, 1404]]
OUT = "dist/gallery"

rows = File.read("README.md").scan(/^\| \[(.+?)\]\((\S+\/([^\/]+)\.zip)\)\s*\| (.+?)\s*\| (.*?)\s*\|$/)
recipes = rows.sort_by { it[2] }.map do |name, zip, slug, shows, needs|
  settings = YAML.load(Zip::File.open("dist/#{slug}.zip") { it.read("src/settings.yml") })
  styles = settings["custom_fields"].find { it["keyname"] == "style" }["options"].map { it.first }
  { slug:, name:, about: needs.empty? ? shows : "#{shows}. Needs: #{needs}", zip:, styles: }
end
shared = recipes.map { it[:styles] }.reduce(:&)
recipes.select! { ARGV.include?(it[:slug]) } if ARGV.any?

FileUtils.mkdir_p(OUT)
page = File.read("gallery/index.html")
File.write("#{OUT}/index.html", page.sub("__DATA__") { JSON.generate({ recipes:, shared:, sizes: SIZES }).gsub("<", '\u003c') })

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
      rescue TRMNLP::RenderError # a photo or font that never arrived
        (tries += 1) < 3 ? retry : raise
      end
      image = screenshot.capture(driver)
      system("magick", image.path, "-colorspace", "Gray", "-define", "webp:lossless=true",
             "#{folder}/#{key}-#{width}x#{height}.webp", exception: true)
      image.unlink
    end
    puts "Drew #{recipe[:name]} at #{width} × #{height}"
  end
end
