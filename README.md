# TRMNL Recipes

E-paper recipes for [Kuroshiro](https://github.com/usetrmnl/kuroshiro) and
[LaraPaper](https://github.com/usetrmnl/larapaper), the self-hosted TRMNL servers.
Every recipe comes in 16 styles plus designs of its own, fits screens from 800 × 480
to 1872 × 1404 and shows one big thing you can read from across a room.

| ![Alerts](https://maxexcloo.github.io/trmnl-recipes/alerts/road-signs-800x480.webp)<br>Alerts, Road Signs                      | ![Weather](https://maxexcloo.github.io/trmnl-recipes/weather/rain-on-the-bridge-800x480.webp)<br>Weather, Rain on the Bridge             | ![Departures](https://maxexcloo.github.io/trmnl-recipes/departures/pixel-scene-800x480.webp)<br>Departures, Pixel Scene        |
| ------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| ![Rooms](https://maxexcloo.github.io/trmnl-recipes/rooms/animals-800x480.webp)<br>Rooms, Cute Animals                          | ![Fuel](https://maxexcloo.github.io/trmnl-recipes/fuel/slot-machine-800x480.webp)<br>Fuel, Slot Machine                                  | ![City Weather](https://maxexcloo.github.io/trmnl-recipes/city-weather/op-800x480.webp)<br>City Weather, Op Art                |
| ![Sky](https://maxexcloo.github.io/trmnl-recipes/sky/visit-the-moon-800x480.webp)<br>Sky, Visit the Moon                       | ![Coffee](https://maxexcloo.github.io/trmnl-recipes/coffee/chalkboard-800x480.webp)<br>Coffee, Chalkboard                                | ![Calendar](https://maxexcloo.github.io/trmnl-recipes/calendar/page-of-a-novel-800x480.webp)<br>Calendar, Page of a Novel      |
| ![Haiku](https://maxexcloo.github.io/trmnl-recipes/haiku/misty-hills-800x480.webp)<br>Haiku, Misty Hills                       | ![Appliances](https://maxexcloo.github.io/trmnl-recipes/appliances/washing-line-800x480.webp)<br>Appliances, Washing Line                | ![Services](https://maxexcloo.github.io/trmnl-recipes/services/wobbly-tower-800x480.webp)<br>Services, Wobbly Tower            |
| ![Network](https://maxexcloo.github.io/trmnl-recipes/network/ticket-800x480.webp)<br>Network, Ticket                           | ![Shopping List](https://maxexcloo.github.io/trmnl-recipes/shopping-list/receipt-800x480.webp)<br>Shopping List, Receipt                 | ![Engravings](https://maxexcloo.github.io/trmnl-recipes/engravings/quiet-800x480.webp)<br>Engravings, Quiet                    |
| ![Year Progress](https://maxexcloo.github.io/trmnl-recipes/year-progress/tree-rings-800x480.webp)<br>Year Progress, Tree Rings | ![Word of the Day](https://maxexcloo.github.io/trmnl-recipes/word-of-the-day/letter-tiles-800x480.webp)<br>Word of the Day, Letter Tiles | ![Bible Verse](https://maxexcloo.github.io/trmnl-recipes/bible-verse/stained-glass-800x480.webp)<br>Bible Verse, Stained Glass |

See every design in the [gallery](https://maxexcloo.github.io/trmnl-recipes/).

## Usage

1. Download a recipe below.
2. Import it as a plugin in Kuroshiro, or with **Import Recipe Archive** in
   LaraPaper's recipes, then fill in the recipe's settings.
3. Tick a **Style** in the settings, or several for a random one on each refresh, then
   add it to a playlist.

In LaraPaper, importing a newer zip updates the recipe and keeps its settings.
Kuroshiro adds a second copy; use `mise run upload` to update one there.

To browse the recipes in LaraPaper's catalogue instead, set this on the server. It
replaces the community catalogue, and installing a recipe again adds a second copy.

```sh
CATALOG_URL=https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/catalog.yaml
```

| Recipe                                                                                                        | Shows                                      | Needs                                             |
| ------------------------------------------------------------------------------------------------------------- | ------------------------------------------ | ------------------------------------------------- |
| [Alerts](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/alerts.zip)                     | Weather warnings, air quality and forecast | Home Assistant, Bureau of Meteorology integration |
| [Appliances](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/appliances.zip)             | Energy use, machines and vacuum            | Home Assistant                                    |
| [Bible Verse](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/bible-verse.zip)           | Verse of the day                           |                                                   |
| [Calendar](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/calendar.zip)                 | Today's and tomorrow's events              | Home Assistant                                    |
| [City Weather](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/city-weather.zip)         | Sydney and Seoul side by side              |                                                   |
| [Coffee](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/coffee.zip)                     | A coffee drink a day                       |                                                   |
| [Departures](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/departures.zip)             | Next trains and ferries                    | Home Assistant, Transport NSW integration         |
| [Dogs](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/dogs.zip)                         | Breed and fact of the day                  |                                                   |
| [Ducks](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/ducks.zip)                       | Duck of the day                            |                                                   |
| [Engravings](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/engravings.zip)             | Public domain engravings                   |                                                   |
| [Fuel](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/fuel.zip)                         | Nearby fuel prices                         | A location in New South Wales                     |
| [Generative Art](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/generative-art.zip)     | New pattern every day                      |                                                   |
| [Ghibli Scenes](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/ghibli-scenes.zip)       | Studio Ghibli film scenes                  |                                                   |
| [Haiku](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/haiku.zip)                       | Haiku through the Australian seasons       |                                                   |
| [Modern Art](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/modern-art.zip)             | Modern artwork of the day                  |                                                   |
| [Network](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/network.zip)                   | Internet speed, UPS and backups            | Home Assistant                                    |
| [Photo of the Day](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/photo-of-the-day.zip) | Photo of the day                           |                                                   |
| [Places](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/places.zip)                     | Remarkable places                          |                                                   |
| [Planes Overhead](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/planes-overhead.zip)   | Nearest plane, its trip and height         | Location                                          |
| [Pokémon](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/pokemon.zip)                   | Random Pokémon                             |                                                   |
| [Rooms](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/rooms.zip)                       | Temperatures, open doors and windows       | Home Assistant                                    |
| [Services](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/services.zip)                 | Uptime checks and cluster health           | Gatus and Prometheus                              |
| [Shopping List](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/shopping-list.zip)       | Open shopping list items                   | Home Assistant                                    |
| [Sky](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/sky.zip)                           | Moon, sun and tides                        | Location                                          |
| [TV Quotes](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/tv-quotes.zip)               | The Simpsons and The Office                |                                                   |
| [Weather](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/weather.zip)                   | Current weather and forecast               | Location                                          |
| [Wildlife](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/wildlife.zip)                 | Recent sightings nearby                    | Location                                          |
| [Word of the Day](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/word-of-the-day.zip)   | Uncommon English words                     |                                                   |
| [XKCD](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/xkcd.zip)                         | Latest comic                               |                                                   |
| [Year Progress](https://github.com/maxexcloo/trmnl-recipes/releases/download/recipes/year-progress.zip)       | How much of the year has passed            |                                                   |

Recipes for Home Assistant need its URL and a long-lived access token; use a
read-only user. Appliances, Departures, Planes Overhead and Rooms also run a
JavaScript transform, which works as is in Kuroshiro and has to be
[enabled in LaraPaper](https://github.com/usetrmnl/larapaper/blob/main/docs/docs/usage/transform.md#enable-transforms).

## Development

Install the
[shared Mise configuration](https://github.com/maxexcloo/dotfiles#shared-tools--tasks)
and Podman or Docker.

```sh
mise run preview weather  # live preview with trmnlp on http://localhost:4567
mise run build            # build every zip and the catalogue into dist/
mise run gallery weather  # draw every design into dist/gallery; leave out the recipe for all
mise run upload weather   # update Kuroshiro; set KUROSHIRO_URL to an address that needs no sign-in
```

Pick a screen size in the preview. Recipes that need your own services preview
with the sample data in their `.trmnlp.yml`.

## Sources

Images, quotes and data are fetched when a recipe runs, are not part of this
repository and belong to their owners:

- **Art:** Cleveland Museum of Art (Engravings),
  [Modern Art of the Day](https://trmnlplugins.xyz)
- **Data:** adsbdb, FuelCheck NSW, iNaturalist, Open-Meteo, OpenSky Network,
  SunriseSunset.io
- **Entertainment:** PokéGen, The Office API, The Simpsons API,
  [Studio Ghibli Backgrounds](https://github.com/aziac/trmnl-ghibli-backgrounds),
  xkcd
- **Photos:** Atlas Obscura, National Geographic, random-d.uk,
  [TRMNL Built](https://github.com/michaelkurath/TRMNL-BUILT), Wikimedia Commons
- **Words:** Dog API, OurManna

Fonts load from Google Fonts, and images pass through wsrv.nl or i0.wp.com for
resizing.

## Licence

AGPL-3.0 - see [LICENSE](LICENSE).
