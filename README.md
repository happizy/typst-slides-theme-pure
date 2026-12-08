# Typst Slides Template

A Typst slide theme with automatic title, contents, section, and content slides,
plus optional side-by-side speaker notes.

### Light theme
<img width="798" height="597" alt="image" src="https://github.com/user-attachments/assets/72ff3ff2-57de-4879-8bb1-64781bfecde7" />

### Dark theme
<img width="799" height="597" alt="image" src="https://github.com/user-attachments/assets/361397b5-7581-4e40-b518-d8b111d2f3a3" />

### Accent color variations
<img width="797" height="597" alt="image" src="https://github.com/user-attachments/assets/fb252f32-addb-4f8d-8831-dfa8f1167713" />


## Quick start

Compile the example with the bundled fonts:

```sh
typst compile slides.typ --font-path theme/fonts
```

Import the theme and wrap the presentation in `slides`:

```typ
#import "theme/typst-theme-izzy.typ": *

#slides(
  title: [Presentation title],
  authors: ("Author",),
  speaker-notes: true,
  title-note: [Introduce the presentation.],
  toc-note: [Present the structure of the talk.],
)[
  = Section title
  #speaker-note([Notes for the section slide.])

  == Content slide
  #speaker-note([Notes for the content slide.])
  Slide content
]
```

Level-one headings create section slides. Level-two headings create content
slides and start a new page. Content that continues onto another page receives
a Roman continuation suffix such as `(ii)`.

## `slides` parameters

The slide height is fixed at `10.5cm`. The `ratio` parameter determines the
width of one slide. Gradients and bands use the theme accent color. Content
slides use a translucent accent box with 6pt of padding on all sides.

| Parameter | Default | Behavior |
| --- | --- | --- |
| `content` | Required | Arbitrary Typst slide content. |
| `title` | `none` | Required presentation title, including when `first-slide` is `false`. |
| `font` | `"Alegreya"` | Presentation font family. |
| `subtitle` | `none` | Subtitle on the generated title slide. |
| `date` | `none` | Date on the generated title slide. |
| `authors` | `()` | One author or an array of authors. |
| `title-logo` | `()` | One item or an array of logos for the title slide's bottom band. The same logos appear centered and muted in table of contents and content slide footers. The theme ignores `none` entries. |
| `ratio` | `4 / 3` | Width-to-height ratio of one slide. |
| `accent-color` | `blue` | Accent for backgrounds, panels, and decorative strokes. |
| `dark-theme` | `false` | Enables an accent-tinted Solarized dark palette. |
| `text-color` | `auto` | Uses black in light mode and a bright tint of the accent in dark mode. Pass a color to override it. |
| `first-slide` | `true` | Whether to generate the title slide. |
| `bg-color` | `auto` | Uses white in light mode and accent-tinted dark teal in dark mode. Pass a color to override the page and notes backgrounds. |
| `toc` | `true` | Whether to generate a table of contents containing level-one sections. |
| `speaker-notes` | `false` | Adds a notes panel beside every slide, doubling the physical PDF page width. |
| `title-note` | `none` | Note for the generated title slide; ignored when that slide is disabled. |
| `toc-note` | `none` | Note for the first generated ToC page; ignored when the ToC is disabled. |
| `counter-total` | `true` | Shows `current / total` page numbers. |
| `contents-label` | `[Contents]` | ToC title and ToC footer label. |
| `slide-label` | `[Slide]` | Slide-number label in speaker-note panels only. |

Page totals include title, ToC, section, content, and continuation pages.
Supplying `title-note` or `toc-note` does not enable speaker notes; set
`speaker-notes: true` explicitly.

## Cards

Use `#card[Content]` for a box that fills the available width with the theme's
accent-derived card color, 4pt rounded corners, and 6pt of inset. Override
`width`, `fill`, `radius`, or `inset` as needed. Other named `box()` options
such as `stroke` and `clip` work too.

```typ
#card[Uses the deck palette.]
#card(width: 60%, radius: 2pt, inset: 8pt)[A smaller card.]
```

## Rounded images and tables

`rdimage` and `rdtable` accept box options in the first pair of parentheses
and native image or table arguments in the second. Both boxes default to
`radius: 4pt` and `clip: true`. The table box also defaults to `stroke: 1pt`.

```typ
#rdimage()("assets/figures/frog.png", width: 8cm)
#rdtable(radius: 6pt, stroke: 0.5pt)(columns: 2, [First], [Second])
```

## Dark theme

Set `dark-theme: true` in `slides(...)` to blend the selected `accent-color`
into the dark page and its surfaces. The palette starts from Solarized teal
and uses a bright tint of the accent for text. [Solarized palette](https://ethanschoonover.com/solarized/)

Preview the example in dark mode with the bundled light logos.

```sh
typst compile slides.typ slides-dark.pdf --font-path theme/fonts --input dark-theme=true
```

## Speaker notes

Use `speaker-note` after the heading of the slide it belongs to:

```typ
#speaker-note([Arbitrary Typst content is supported.])
```

Notes after a section heading (`=` or `#hidden-section`) appear on the section
divider in the order written. The next section or content-slide heading ends
that section’s notes. Within a content slide, notes follow the segment where
they are written. To annotate an explicit continuation, put the note after
its `pagebreak()`:

```typ
#pagebreak()
#speaker-note([Notes for this continuation.])
Continuation content
```

Title and contents notes use the dedicated `title-note` and `toc-note`
parameters.

## Sections and contents

The automatic ToC contains level-one sections, not individual content slides.
Use `hidden-section` to create a visible, numbered section slide that is omitted
from the ToC:

```typ
#hidden-section([Internal section])
```

Its child slides remain visible in the section overview.

## Footnotes

A wildcard theme import replaces Typst's native `footnote` with a compatible
run-in implementation. Footnotes on the same page are rendered compactly on
one line. The content box ends above the bottom footnote area and gets shorter
as that area grows. All native arguments remain available, plus `newline: true`:

```typ
#footnote[First definition]
#footnote(newline: true)[Start this definition on a new line]
```

Call `footnotes-display()` to place the current page's footnotes at that point
inside the content box:

```typ
#footnotes-display()
```

## French date helper

An optional helper formats today's date in French:

```typ
#import "theme/date-fr.typ": date-fr

#slides(
  title: [Présentation],
  date: date-fr(),
)[...]
```
