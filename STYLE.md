# Style Guide

Every recipe uses **Mi Casa Pixel**: Departure Mono, framed cards with an offset
shadow and pixel art. Recipes use the shared classes and sprites in
`shared.liquid` and add only layout of their own.

## Panels

Every recipe is checked at three sizes:

| Panel              | Pixels      | Greys | Read From |
| ------------------ | ----------- | ----- | --------- |
| Seeed E1003, 10.3" | 1872 × 1404 | 16    | 2–3 m     |
| M5 PaperS3, 4.7"   | 960 × 540   | 16    | 1 m       |
| Seeed E1001, 7.5"  | 800 × 480   | 4     | 0.6 m     |

LaraPaper does not dither, so photos go through the script in `shared.liquid`,
and interface greys stay on the even 8-step grid.

## Rules

- Black text on white; no grey or tinted fills unless they carry meaning.
- Data screens: title top-left, date top-right, other meta bottom-right. Image
  screens have no screen title; their words and caption say what they show.
- 24-hour times; dates as "Friday 4 December" or "Fri 4 Dec" (no year unless
  another year); Title Case for short labels and status text ("Updated 18:30").
- Every size comes from the type tokens in `shared.liquid` (small panels
  are 560px tall or less: PaperS3 and E1001). No wrapping except prose; no
  truncation except an ellipsis on long titles, captions and prose: size or
  choose content to fit, and show less on smaller panels.
- No wasted space and no duplicated information; one hero value per card.
- Icons only where they carry data (weather conditions, moon phase); never as
  decoration beside labels.
- Data screens get one data-driven friend (Calendar and Departures use inline
  sprites instead). The friend never reserves space: the script places it in a
  free card corner, smaller if needed, or leaves it out.
- Image screens get no decoration. Photos run edge to edge or full height beside
  the words; artwork, sprites and comics are fitted, never cropped.
- No source or "powered by" names; credits for artists and photographers are
  fine.
- Each screen is one self-contained recipe; no splits or mashups.

## Type Tokens

Defined in `shared.liquid`: `--title` (`.ds-title`), `--label` (`.lbl`),
`--body` (default text), `--small` (`.sm`, `.ds-date`), `--value` (`.val`),
`--big` (`.big`, card hero) and `--hero` (`.hero`, single headline number).

## Components

Data screen:

```liquid
<div class="ds"><div class="ds-page">
  <header class="ds-head"><h1 class="ds-title">Network</h1><span class="ds-date">{{ 'now' | date: '%A %-d %B' }}</span></header>
  <main class="ds-body">
    <section class="blk"><h2 class="lbl">Internet</h2>
      <div class="stats"><div class="stat"><span class="sm">Ping</span><b class="val">6</b><span class="sm">ms</span></div></div>
    </section>
  </main>
  <footer class="ds-foot">{% render 'stale', fetched: trmnl.plugin_settings.data_fetched_utc %}</footer>
  {% render 'sprite_spider', cls: 'friend' %}
</div></div>
```

- `.blk` card (`.blk-head` for label + right meta, `.blk-bare` for no label).
- `.stats` / `.stat` (columns), `.list` / `.row` (ruled rows), `.empty` (centred
  message), `.ds-foot` (bottom-right meta; collapses when empty).

Image screen:

```liquid
<div class="ds"><div class="md crop">
  <img class="md-img image-dither" src="{{ src | escape }}" alt="">
  <div class="md-col">
    <div class="md-words"><h2 class="md-name">…</h2><p class="md-text">…</p></div>
    <p class="md-cap"><span>Name</span><span>Credit</span></p></div>
</div></div>
```

`crop` marks a photo (may fill the screen); omit for artwork. `gap` keeps a
framed image off the edges. `.md-words` is
optional. The script picks `md-fill`, `md-side` or `md-wide` from aspect ratio.

Sprites live in `shared.liquid`: `{% render 'sprite_owl', cls: 'friend' %}`
for the friend, `cls: ''` for inline art, and `{% render 'weather_icon', code: 3 %}`.
