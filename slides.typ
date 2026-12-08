#import "theme/typst-theme-izzy.typ": *
// #import "theme/date-fr.typ": date-fr // Optional French date helper.


#let dark-theme = true
#let logo-variant = if dark-theme { "white" } else { "black" }

#slides(
  accent-color: green,
  dark-theme: dark-theme,
  font: "Alegreya",
  // ratio: 16 / 9,
  ratio: 4 / 3,
  // speaker-notes: true,
  counter-total: false,
  toc: true,
  title: [Presentation Title],
  subtitle: [Presentation Subtitle],
  authors: ("Author Name",),
  date: datetime.today().display("[day] [month repr:short] [year]"),
  // date: date-fr(), // Requires the optional import above.
  title-logo: (
    image("assets/logos/helmet-" + logo-variant + ".png", height: 0.8cm),
    image("assets/logos/zaku-" + logo-variant + ".png", height: 0.8cm),
  ),
  title-note: [This note appears only on the title slide.],
  toc-note: [This note appears only on the first ToC page.],
  // slide-label: [Diapositive], // Customizes "Slide".
  // contents-label: [Contenu], // Customizes "Contents".
)[
  #set text(size: 0.94em)

  = Theme Introduction

  #speaker-note([
    Speaker notes can contain almost any Typst content, including:

    - Lists
    - _Emphasis_
    - Mathematics and shapes
    - Images

    For example:
    #rect($k "is a constant"$)
    #image("assets/figures/Tetrahedron.png", width: 1cm)
  ])

  == Grids, boxes, code, quotes, and terms
  #grid(
    columns: (1fr, 1.2fr),
    gutter: 0.76em,
  )[
    #card[
      *Code snippets*
      #zebraw(comment-flag: [$~~>$], highlight-lines: (
        (1, [For a more advanced example, see Zebraw @zebraw.]),
      ))[
        ```typ
        = Section title
        == Slide title
        Typst combines markup, scripting, and typesetting in one system.
        ```
      ]

      ```py
      def simple_snippet():
          print("Hello, World!")

      simple_snippet();
      ```
      #v(1fr)
    ]
  ][
    #card[
      *Quotes, terms, and mathematics*

      Quotes can include attributions, while term lists pair terms with descriptions:
      #quote(
        attribution: [_Char Aznable_],
      )[The people who remain on Earth do nothing but pollute it, because their souls are weighed down by gravity.]

      / Term title:
        A description aligned with its term.
        #v(1fr)
    ]
  ]

  == Figures, tables, and page breaks

  #speaker-note([
    This note belongs to the main figures-and-tables segment. To annotate a
    continuation, place its speaker note after the explicit `#pagebreak()`.
  ])

  #grid(columns: (1fr, 1.6fr), gutter: 0.75em)[
    #card[
      *Figures*
      #figure(caption: [Picture of a frog])[
        #rdimage()("assets/figures/frog.png")
      ]<fig:frog>
      Figures can have captions and labels. Reference a labeled figure with #ref(<fig:frog>).#v(1fr)
    ]
  ][
    #card[
      *Tables*

      #figure(caption: [Volume formulas])[
        #context rdtable(
          stroke: (thickness: 1pt, paint: table.stroke.paint),
        )(
          columns: (1fr, auto, auto),
          inset: 10pt,
          align: horizon,
          table.header([], [*Volume*], [*Parameters*]),
          image("assets/figures/Cylinder.png"),
          $ pi h (D^2 - d^2) / 4 $,
          [
            $h$: height \
            $D$: outer radius \
            $d$: inner radius
          ],

          image("assets/figures/Tetrahedron.png"),
          $ sqrt(2) / 12 a^3 $,
          [$a$: edge length],
        )
      ]<tab:volumes>
      Tables can be labeled and referenced in the same way: #ref(<tab:volumes>).#v(1fr)
    ]
  ]
  #pagebreak()
  #speaker-note([This note belongs to the continuation page.])
  This continuation page#footnote([A continuation page belongs to the preceding slide.]) was created with `#pagebreak()`. Typst can also create one automatically when content#footnote([By default footnotes sit on the same line.]) overflows#footnote(newline: true)[`newline` forces footnotes to start on a new line.].#footnote(newline: false)[Footnotes push the content area up to have sufficient space.]

  #hidden-section([Section omitted from the ToC])
  == Content in a hidden section
  #speaker-note([Speaker notes also work on slides within hidden sections.])
  This section remains numbered but does not appear in the ToC.

  *References*
  #text(size: 0.8em)[#bibliography("refs.bib", full: true)]

  = Conclusion
  == Thank you
  This theme is based on *diatypst* @diatypst.

  It retains many of the original features while providing a personalized look and feel. It is also designed for presenters who need Beamer-inspired speaker notes.

  *Slides with speaker notes can be presented with Pympress @pympress or other tools that support Beamer-style notes.*


  #card[If you find the theme useful, consider starring the repository #text(size: 2em)[$star$]]
]
