# Draws every design with trmnlp's own renderer and writes the gallery to dist/gallery.
# Run it with `mise run gallery`, which starts it inside the trmnlp container.
require "/app/lib/trmnlp/firefox_driver"
require "/app/lib/trmnlp/screenshot"
require "fileutils"
require "json"
require "yaml"

SIZES = [[800, 480], [960, 540], [1872, 1404]]
OUT = "dist/gallery"

catalog = JSON.parse(File.read("dist/catalog.yaml"))
recipes = Dir.children("recipes").sort.map do |slug|
  entry = catalog.fetch("maxexcloo-#{slug}")
  settings = YAML.load_file("recipes/#{slug}/src/settings.yml")
  styles = settings["custom_fields"].find { it["keyname"] == "style" }["options"].map { it.first }
  { slug:, name: entry["name"], about: entry["author_bio"]["description"], zip: entry["trmnlp"]["zip_url"], styles: }
end
shared = recipes.map { it[:styles] }.reduce(:&)
recipes.select! { ARGV.include?(it[:slug]) } if ARGV.any?

FileUtils.mkdir_p(OUT)
page = File.read("gallery/index.html")
File.write("#{OUT}/index.html", page.sub("__DATA__") { JSON.generate({ recipes:, shared:, sizes: SIZES }).gsub("<", '\u003c') })

Thread.abort_on_exception = true
recipes.each_slice(8) do |some|
  some.map { |recipe| Thread.new { system("trmnlp", "build", "--quiet", "--dir", "recipes/#{recipe[:slug]}", exception: true) } }.each(&:join)
end

queue = Queue.new(recipes.product(SIZES)).close
# Mostly waits for fonts, so more browsers than cores; they clash if started together.
drivers = Array.new([queue.size, 8].min) { TRMNLP::FirefoxDriver.build }
drivers.map do |driver|
  Thread.new do
    screenshot = TRMNLP::Screenshot.new(pool: nil)
    while (recipe, (width, height) = queue.pop)
      folder = "#{OUT}/#{recipe[:slug]}"
      html = File.read("recipes/#{recipe[:slug]}/_build/full.html")
      FileUtils.mkdir_p(folder)
      recipe[:styles].each do |_, key|
        design = html.sub(/data-style="[^"]*"/, %(data-style="&quot;#{key}&quot;"))
        screenshot.show(driver, design, width, height, wait_for: "document.readyState === 'complete'", wait_for_timeout: 20)
        image = screenshot.capture(driver)
        system("magick", image.path, "-colorspace", "Gray", "-define", "webp:lossless=true",
               "#{folder}/#{key}-#{width}x#{height}.webp", exception: true)
        image.unlink
      end
      puts "Drew #{recipe[:name]} at #{width} × #{height}"
    end
  end
end.each(&:join)
