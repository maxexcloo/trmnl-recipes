# Style Guide

Every recipe fills one **poster**: a short line, one big thing, a detail and a few
rows, or one picture with a caption. `shared.liquid` lays it out in the style the
recipe's **Style** setting picks, so a recipe holds content only: no CSS, sizes
or drawings of its own.

## Styles

| Style      | Value    | Look                                    |
| ---------- | -------- | --------------------------------------- |
| Quiet      | `quiet`  | White space, one hairline per fact      |
| Editorial  | `edit`   | A page from a magazine                  |
| Soft       | `soft`   | Rounded tiles in tones of grey          |
| Line       | `line`   | Rounded type beside a line drawing      |
| Geometric  | `geo`    | Turned quarter circles, heavy type      |
| Glow       | `grain`  | Dithered light and shadow               |
| Dot Matrix | `dot`    | Dot lettering and drawings made of dots |
| Op Art     | `op`     | Words that swell out of fine lines      |
| Ticket     | `ticket` | A torn ticket with a barcode            |
| Route      | `route`  | A transit line with a stop per fact     |
| Blueprint  | `plan`   | White drawings on a black grid          |
| Ink        | `ink`    | Brush rings and misty mountains         |
| Woodcut    | `lino`   | Carved drawings beside slab type        |
| Contrast   | `bold`   | Half black, half white, huge type       |
| Pixel      | `pixel`  | Windows and icons in square pixels      |
| Cute       | `cute`   | Stickers on spotted paper               |

Most recipes also have **designs of their own**, such as Calendar's Bookshelf or
Fuel's Slot Machine, listed after these in the same setting. With several ticked, each
refresh draws one at random.

## Panels

Every recipe is checked at three sizes:

| Panel              | Pixels      | Greys | Read From |
| ------------------ | ----------- | ----- | --------- |
| Seeed E1003, 10.3" | 1872 × 1404 | 16    | 2–3 m     |
| M5 PaperS3, 4.7"   | 960 × 540   | 16    | 1 m       |
| Seeed E1001, 7.5"  | 800 × 480   | 4     | 0.6 m     |

Not every server dithers, so the script draws photos and glows at the panel's own
pixels in a few even greys, and picks interface greys from the same set.

## Rules

- One big thing per poster. Show less rather than smaller: text shrinks to about
  2 mm on the 4.7" panel, then shortens with an ellipsis.
- Say nothing twice, and give every recipe an empty state ("All Clear").
- Artwork is never cropped; photos fill the screen only if little is lost.
- 24-hour times; dates as "Friday 25" or "Fri 25"; Title Case for the big line and
  row labels, sentence case for the detail.
- No source or "powered by" names; credits for artists and photographers are fine.
- Each screen is one self-contained recipe; no splits or mashups.

## Markup

```liquid
<main class="poster" data-style="{{ trmnl.plugin_settings.custom_fields_values.style | default: 'line' }}" data-art="rain">
  <p class="kick">Sydney</p>
  <h1 class="big">17°</h1>
  <p class="sub">Drizzle</p>
  <div class="rows">
    <p class="row"><b>Rain</b><i>100%</i></p>
  </div>
</main>
```

- Empty elements are removed. `row on` marks a row that needs attention and
  `row head` a heading. Put the most important rows first: those that do not fit
  are left out, or counted as "+3 more" with `<div class="rows" data-count>`.
- `data-art` names a drawing in `shared.liquid`; `moon` also takes `data-phase`,
  from 0 (new) to 1.
- Text: `<div class="body"><div>…</div></div>`, with an optional `by` line below.
- Picture: `<img data-src="…">` and `<div class="cap">` holding a `ttl` and `sub`.
  Add `data-photo` to a photo, or `data-plain` to skip dithering line art.
- Two halves: `<section class="half" data-art="…">` with `n`, `t` and `d` lines;
  add `night` to darken one.
- `data-seed` alone draws a pattern.
- `{% render 'stale' %}` after the short line adds the time of old data.

## A Recipe's Own Designs

A design draws the whole screen as one SVG from the markup above, so it gets the
same live words and empty states as the styles. Define it in a script at the end of
the recipe's `full.liquid` and add its key to the `style` options, which hold only the
recipe's own designs; `mise run build` puts the styles above in front of them:

```html
<script>
  window.designs = {
    // The minutes, as large as they go.
    minutes: {
      fonts: "Anton&family=Archivo:wght@800",
      draw: ({ kick, big, rows }, { W, line }) =>
        `${line(40, 110, kick, W - 80, 72, "800 Archivo")}${line(40, 620, big, W - 80, 520, "Anton")}`,
    },
  };
</script>
```

- The canvas is 702 high and `W` wide: 936, 1170 or 1248. Use the whole width.
- Pass every word through `line` or `block`, which escape it and shrink it to fit.
- Take greys from `grey`, textures from `shade` and pictures from `photo`: they match
  what the panel can show. `tools` in `shared.liquid` lists the rest.
- Any `data-` attribute on `<main>` or a row reaches `draw`, for facts the styles do
  not show.
- Return nothing to fall back to Quiet, for example when there is no data to draw.
