/* =======================================================================
Typst presentation template  |  Younes Lab
reading the code
  #name(...)[...]   `#` starts a command. Inside ( ) go the settings,
                    inside [ ] goes the content (called the "body").
  #set ...          changes the default style of an element.
  #show: ...        applies something to everything that follows.
  #let ...          creates your own variable or function.
  // ...            is a comment, Typst ignores it.
======================================================================== */

#import "@preview/touying:0.8.0": *       // the presentation package
#import themes.simple: *                  // the "simple" theme that comes with it
#import "@preview/cades:0.3.1": qr-code   // QR codes (see section "QR-Codes")

#import "settings.typ": *
#import "helpers.typ": *

// ======================================================================
//  presentation settings  (theme, default styles)
//  These must live in this file: `#show` and `#set` rules only apply
//  to the file they are written in, not to the files that import it.
// ======================================================================

#show: simple-theme.with(
  aspect-ratio: "16-9",                 // or "4-3"
  primary: accent-color,                // color of *bold* text and of the speaker-notes panel
  header: slide-header,
  footer: slide-footer,
  footer-right: none,                   // the slide number is already in our footer
  subslide-preamble: none,              // don't repeat the heading on step-by-step slides
  config-page(
    fill: background-color,
    margin: (top: 3em, bottom: 2em, x: 2em),
  ),
  config-common(
    show-notes-on-second-screen: if show-speaker-notes { right } else { none },
  ),
)

#set text(font: body-font, size: body-font-size, fill: text-color, hyphenate: false)
#set par(justify: true) // makes text look cleaner
#set heading(numbering: "1.1.")
#set math.equation(numbering: "(1)")

#show heading.where(level: 1): set text(size: 24pt, fill: accent-color)
#show heading.where(level: 2): set text(size: 20pt, fill: accent-color)
#show heading: set block(below: 0.8em)
#show link: set text(fill: highlight-color)
#show ref: set text(fill: highlight-color)
#show raw: set text(font: body-font)
#show raw.where(block: false): set text(size: 1.2em)   // inline code as big as the text around it

// ======================================================================
//  slides
// ======================================================================

#title-slide[
  #grid(
    columns: (1fr, 1fr, 1fr),
    align: (left, center, right),
    [
      #box(
        stroke: text-color+2pt,
        height: 1.2cm,
        inset: 10pt
      )[\#logo1.png]
    ],
    [
      #text(size: 24pt, fill: text-color, style: "oblique")[Younes Lab Academy]
    ],
    [
      #box(
        stroke: text-color+2pt,
        height: 1.2cm,
        inset: 10pt
      )[\#logo2.png]
    ]
  )
  #v(1fr)
  #box(
    radius: 20pt,
    inset: 30pt,
    stroke: text-color + 2pt,
  )[
    #text(size: 36pt, weight: "bold", presentation-title)
  ]
  #v(0.5cm)
  #text(size: 20pt, fill: muted-text-color, presentation-subtitle)

  #author-name
  #v(0.5cm)


  #align(center)[
    #grid(
      columns: 2,
      column-gutter: 5cm,
      align: (left, left),
      [
        Supervisor:\
        - Younes Toumi
        - YounesLab
      ],
      [
        Examiner:\
        - Younes Toumi
        - YounesLab
      ],
    )
  ]

  #v(0.5fr)
  #datetime.today().display("[day] [month repr:long] [year]")
]

#slide[
  #unnumbered-heading[Outline]
  // `outline` lists every numbered heading. `depth: 1` keeps only the sections.
  #columns(2, outline(title: none, depth: 2))
]

#slide[
  #unnumbered-heading[Before You Start]
  #grid(
    columns: (1fr, auto),
    align: (left, center),
    column-gutter: 2cm,
    [
      *1. Install Typst* from #link("https://github.com/typst/typst")[github.com/typst/typst]. The "Installation" section lists the command for your system.

      *2. Install VS Code* and the extension *Tinymist Typst*. It gives you a live preview: every edit shows up instantly.

      *3. Create a file* ending in `.typ` and click *Preview* above the first line.

      #small-note[Tip: press Ctrl+Shift+P, type "Typst Preview" and pick the browser option to show the preview on a second screen.]
    ],
    code-window("terminal")[
      ```bash
      # macOS / Linux with Homebrew
      brew install typst

      # Windows
      winget install --id Typst.Typst

      # Linux: your package manager, or
      sudo snap install typst

      # check that it works
      typst --version
      ```
    ],
  )
]

// ----------------------------------------------------------------------------
//  1. PRESENTATION SETTINGS
// ----------------------------------------------------------------------------
#slide[
  = Presentation Settings
  #grid(
    columns: (1fr, auto),
    align: (left, center),
    column-gutter: 2cm,
    [
      Every presentation starts with three steps:

      + *Import* the packages with `#import`. Packages are libraries made by other people, like in Python.

      + *Apply* a theme to the whole document with `#show:`. This turns pages into 16:9 slides.
      + *Set* default styles with `#set`: text color, font, heading numbers.

      #v(0.5em)
      #small-note[In this file, the colors and the font are variables in the "your settings" part at the top, so you change them in one place.]
    ],
    code-window("main.typ")[
      ```typ
      // 1. import
      #import "@preview/touying:0.8.0": *
      #import themes.simple: *

      // 2. apply the theme
      #show: simple-theme.with(
        aspect-ratio: "16-9",
        config-page(fill: rgb("#120f30")),
      )

      // 3. default styles
      #set text(fill: white, font: "Ubuntu Mono")

      #slide[
        = My first slide
        Hello world!
      ]
      ```
    ],
  )
]

#slide[
  == Styling Text
  #grid(
    columns: (1.5fr, auto),
    align: (left, center),
    column-gutter: 0.5cm,
    [
      Most elements in Typst use the same setting names:

      / `fill`: the color, e.g. `rgb("#f5b942")` or `red`
      / `size`: e.g. `24pt`
      / `weight`: `"regular"` or `"bold"`
      / `style`: `"normal"` or `"italic"`

      #v(0.3em)
      `#set text(...)` changes *all* the text that follows. `#text(...)[...]` changes only one piece.

      #align(center)[
        #code-window("main.typ")[
          ```typ
          #text(fill: rgb("#f5b942"), size: 32pt, weight: "bold")[Python]
          ```
        ]
      ]
    ],
    align(center + horizon)[
      #text(fill: highlight-color, size: 32pt, weight: "bold")[Python]
      #v(0.5em)
      #text(fill: rgb("#e05d44"), style: "italic")[italic and red]
      #v(0.5em)
      #text(fill: accent-color, size: 24pt)[accent color, 24pt]
      #v(0.5em)
      Markup shortcuts: \*bold\* and \_italic\_
    ],
  )
]

// ----------------------------------------------------------------------------
//  2. HEADINGS
// ----------------------------------------------------------------------------
#slide[
  = Headings
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    [
      Each \``=`\` adds one level:

      #align(center)[
        #code-window("main.typ")[
          ```typ
          = Section          // level 1
          == Subsection      // level 2
          === Subsubsection  // level 3
          ```
        ]
      ]

      In this template, every slide starts with a heading. The current level-1 heading is also shown in the header at the top of the slide, and all of them appear in the outline.

      #small-note[For a heading without number, use `#unnumbered-heading[...]` from the helpers.]
    ],
    [
      Numbers are switched on once, at the top of the file:
      #code-window("main.typ")[
        ```typ
        #set heading(numbering: "1.1.")
        ```
      ]
      The pattern decides the style. For the 3rd subsection of section 2:
      #align(center, table(
        columns: 2,
        stroke: none,
        inset: (x: 14pt, y: 6pt),
        fill: (_, row) => if row == 0 { accent-color.transparentize(70%) },
        [*pattern*], [*result*],
        ..("1.1.", "1.a)", "I.1", "(1.1)").map(pattern => (raw(pattern), numbering(pattern, 2, 3))).flatten(),
      ))
    ],
  )
]

// ----------------------------------------------------------------------------
//  3. BOXES
// ----------------------------------------------------------------------------
#slide[
  = Boxes
  #grid(
    columns: (1.15fr, auto),
    column-gutter: 2cm,
    [
      A `box` frames its content. Add the settings one by one:

      / `fill`: background color
      / `inset`: space between the edge and the content
      / `stroke`: border, `color + thickness`
      / `radius`: how round the corners are
      / `width`, `height`: `auto` fits the content; also `5cm`, `50%`, ...

      #align(center)[
        #code-window("main.typ")[
          ```typ
          #box(
            fill: rgb("#ffffff22"),
            inset: 12pt,
            stroke: rgb("#ffffff") + 2pt,
            radius: 10pt,
          )[My boxed text]
          ```
        ]
      ]
    ],
    align(center + horizon, stack(
      dir: ttb,
      spacing: 18pt,
      box(fill: white.transparentize(80%))[only `fill`],
      box(fill: white.transparentize(80%), inset: 12pt)[`+ inset`],
      box(fill: white.transparentize(80%), inset: 12pt, stroke: white + 2pt)[`+ stroke`],
      box(fill: white.transparentize(80%), stroke: white + 2pt, inset: 12pt, radius: 10pt)[`+ radius`],
      box(fill: white.transparentize(80%), stroke: white + 2pt, inset: 12pt, radius: 10pt, width: 8cm)[`+ width: 8cm`],
    )),
  )
]

#slide[
  == Make Your Own Box with `#let`
  #grid(
    columns: (1.15fr, 1fr),
    column-gutter: 2cm,
    [
      Typing all the settings every time is tedious. `#let` saves them as your own function. `body` is whatever you put inside the `[ ]` when you use it.

      #align(center)[
        #code-window("main.typ")[
          ```typ
          // define it once
          #let key-box(body) = block(
            width: 100%,
            fill: rgb("#8b7cf626"),
            stroke: rgb("#8b7cf6") + 1.5pt,
            inset: 12pt,
            radius: 10pt,
            body,
          )

          // use it anywhere
          #key-box[Remember this!]
          ```
        ]
      ]
    ],
    align(top)[
      #key-box[*Remember this!* A `key-box` for the one idea your audience should take home.]
      #v(1em)
      #small-note[
        `box` vs `block`: a `box` sits inside a line of text like a word, a `block` takes a full line of its own. That's why `key-box` uses `block`.
      ]
      #v(1em)
      #small-note[All the helpers of this template (`key-box`, `code-window`, `qr-card`, ...) are in the "helpers.typ" part of the file.]
    ],
  )
]

// ----------------------------------------------------------------------------
//  4. CODE SNIPPETS
// ----------------------------------------------------------------------------
#slide[
  = Code Snippets
  #grid(
    columns: (1.5fr, 1fr),
    align: (left, center),
    column-gutter: 2cm,
    [
      Like in Markdown: wrap code in backticks. One backtick for code inside a sentence: `x = 42`. Three backticks for a block. Write the language right after them to get the colors: `py`, `julia`, `matlab`, `rust`, `bash`, `typ`, ...

      #align(center)[
        #code-window("main.typ")[
          ````typ
          ```py
          def square(x):
              return x ** 2
          ```
          ````
        ]

      ]
    ],
    align(left+top)[
      Python:
      ```py
      def square(x):
          return x ** 2
      ```
      #v(1em)
      Julia:
      ```julia
      square(x) = x^2
      ```
      #v(1em)
      MatLab:
      ```matlab
      square = @(x) x.^2;
      ```
    ],
  )
]

#slide[
  == A Code Box that Looks Like an Editor
  #grid(
    columns: (1.5fr, 1fr),
    align: (left, center),
    column-gutter: 1cm,
    [
      The `code-window` helper puts a code block inside a box with the three window dots and a file name.

      Inside, it is a `box` containing a `grid` with two rows: the window bar on top, the code below. The window bar is itself a `grid` with two columns: the dots and the file name.

      #align(center)[
        #code-window("main.typ")[
          ````typ
          #code-window("main.py", show-line-numbers: true)[
            ```py
            # python code inside
            # ...
            ```
          ]
          ````
        ]
      ]
    ],
    align(horizon, code-window("main.py", show-line-numbers: true)[
      ```py
      import numpy as np

      def get_size(a, b):
          return np.hypot(a, b)

      print(get_size(a=1, b=2))
      ```
    ]),
  )
]

// ----------------------------------------------------------------------------
//  5. MATHEMATICAL EQUATIONS
// ----------------------------------------------------------------------------
#slide[
  = Mathematical Equations
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    column-gutter: 1cm,
    [
      Math goes between dollar signs.
      / `$a x = b$`: inside the sentence: $a x = b$
      / `$ a x = b $`: with spaces: on its own, centered line

      Differences with LaTeX:
      - no backslash and no braces: `cal(B)` instead of `\mathcal{B}`
      - `a/b` makes a fraction
      - put spaces between letters: `$a x$` is $a$ times $x$, while `$ax$` is an error (Typst looks for a symbol called "ax")
    ],
    [
      #code-window("main.typ")[
        ```typ
        $ cal(B)^2 / 2 = integral_0^1 x #h(2mm) dif t $
        $ sum_(i=1)^n i = (n (n+1)) / 2 $
        $ vec(x, y) = mat(1, 0; 0, -1) vec(a, b) $
        ```
      ]
      #v(0.5em)
      #set math.equation(numbering: none)  // no numbers on this slide only
      $ cal(B)^2 / 2 = integral_0^1 x #h(2mm) dif t $
      $ sum_(i=1)^n i = (n (n+1)) / 2 $
      $ vec(x, y) = mat(1, 0; 0, -1) vec(a, b) $
    ],
  )
]

#slide[
  == Numbering and Referencing Equations
  #grid(
    columns: (1fr, 1fr),
    align: (left, left),
    column-gutter: 2cm,
    [
      Numbers are switched on once at the top, like headings:
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #set math.equation(numbering: "(1)")
          ```
        ]
      ]
      Give an equation a *label* with `<eq:name>` right after it, then refer to it with `@eq:name`. The number updates by itself when you add or move equations.
      #align(center)[
        #code-window("main.typ")[
          ```typ
          $ F = m a $ <eq:newton>
          As @newton shows, ...
          ```
        ]
      ]
    ],
    align(top)[
      Newton's second law:
      $ bold(F) = m bold(a) $ <eq:newton>

      For a falling ball, align several lines with `&` and break them with `\`:
      $
        m dot.double(y) & = - m g \
        dot(y)(t)       & = - g t + v_0
      $ <eq:falling-ball>

      As @eq:newton shows, the mass cancels out in @eq:falling-ball.
    ],
  )
]

// ----------------------------------------------------------------------------
//  6. GRIDS AND PLACEMENT
// ----------------------------------------------------------------------------
#slide[
  = Grids and Placement
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 2cm,
    [
      A `grid` places content in columns and rows, like an invisible table. Every `[ ]` after the settings is one cell, filled left to right.

      / `columns`: `3` for three equal columns, or widths like `(1fr, 2fr)`. `fr` means "fraction of the space left"
      / `gutter`: the space between cells (or `column-gutter` and `row-gutter` separately)
      / `align`: e.g. `center + horizon` (horizon = vertical middle)

      #align(center)[
        #code-window("main.typ")[
          ```typ
          #grid(
            columns: (1fr, 2fr, 1fr),
            gutter: 10pt,
            [A], [B], [C], [D], [E], [F],
          )
          ```
        ]
      ]
    ],
    align(top)[
      #let demo-cell(body) = box(width: 100%, height: 2cm, fill: accent-color.transparentize(75%), radius: 6pt, align(center + horizon, body))
      #grid(
        columns: (1fr, 2fr, 1fr),
        gutter: 10pt,
        demo-cell[A], demo-cell[B], demo-cell[C],
        demo-cell[D], demo-cell[E], demo-cell[F],
      )
      #v(0.5em)
      #small-note[Every slide of this template is a two-column grid: the explanation on the left, the example on the right.]
    ],
  )
]

#slide[
  == Spacing and Alignment
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    column-gutter: 1cm,
    [
      / `#v(1cm)`, `#h(1cm)`: vertical / horizontal space (negative values also possible)

      / `#v(1fr)`: pushes everything after it to the bottom. Two of them center things vertically
      
      / `#align(center)[...]`: `left`, `center`, `right` and `top`, `horizon`, `bottom`
      
      / `#place(top + right)[...]`: puts something at a fixed spot, on top of everything else. It takes no room
      
      #v(0.5em)
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #place(top + right, dx: -10pt, dy: 10pt)[NEW!]
          #align(center)[centered text]
          ```
        ]
      ]
    ],
    [
      #box(width: 100%, height: 7cm, stroke: muted-text-color + 1pt, radius: 10pt, inset: 12pt)[
        #place(top + right, dx: -10pt, dy: 10pt, box(fill: highlight-color, inset: 6pt, radius: 4pt, text(fill: black)[NEW!]))
        left (default)
        #v(1fr)
        #align(center)[centered, pushed down by `#v(1fr)`]
        #v(1fr)
        #align(right)[right]
      ]
    ],
  )
]

// ----------------------------------------------------------------------------
//  7. IMAGES AND FIGURES
// ----------------------------------------------------------------------------
#slide[
  = Images and Figures
  #grid(
    columns: (1.5fr, 1.2fr),
    column-gutter: 2cm,
    [
      `#image("path")` shows a PNG, JPG, SVG or GIF. The path starts from the folder of this file. Give it a `width` or a `height`, not both, to keep its proportions.

      Wrap it in a `figure` to get a caption and a number. Inside `figure(...)` you call `image` *without* the `#`, because you are already in code.
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #figure(
            image("figures/temperature-plot.svg", width: 90%),
            caption: [Temperature during one night],
          ) <temperature-plot>

          As seen in @fig:temperature-plot, ...
          ```
        ]
      ]
    ],
    align(top)[
      #figure(
        image("figures/temperature-plot.svg", width: 100%),
        caption: [Temperature during one winter night],
      ) <fig:temperature-plot>
      As seen in @fig:temperature-plot, it drops below zero before midnight.
    ],
  )
]

// ----------------------------------------------------------------------------
//  8. BIBLIOGRAPHY
// ----------------------------------------------------------------------------
#slide[
  = Bibliography
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 2cm,
    [
      + Put your references in a `.bib` file (Zotero, Google Scholar and most journals export BibTeX). Each entry has a *key*, like `lorenz1963`.
      + Cite with `@key` anywhere in the slides.
      + Call `#bibliography(...)` once, usually on the last slides. It lists only the references you cited.
      #align(center)[
        #code-window("references.bib")[
          ```bib
          @article{lorenz1963,
            author  = {Lorenz, Edward N.},
            title   = {Deterministic Nonperiodic Flow},
            journal = {J. Atmos. Sci.},
            year    = {1963},
          }
          ```
        ]
      ]
    ],
    [
      #code-window("main.typ")[
        ```typ
        Typst was created as a master thesis
        project @madje2022 @haug2022.

        #bibliography("references.bib", style: "ieee")
        ```
      ]
      #v(0.5em)
      #key-box[
        Typst was created as a master thesis project @madje2022 @haug2022. Chaos theory started with a weather model @lorenz1963.
      ]
      #small-note[Other styles: `"apa"`, `"nature"`, ... The list is on the next slide.]
    ],
  )
]

#slide[
  #bibliography("references.bib", style: "ieee")

]

// ----------------------------------------------------------------------------
//  9. READING EXTERNAL DATA
// ----------------------------------------------------------------------------
#slide[
  = Reading External Data
  #grid(
    columns: (1.25fr, 1fr),
    column-gutter: 2cm,
    [
      Typst can read data files directly: `csv(...)`, `json(...)`, `yaml(...)`, `toml(...)`. When the file changes, the slide updates. No copy-pasting numbers from your workspace!

      #align(center)[
        #code-window("main.typ")[
          ```typ
          #let night-data = csv("data/night-temperatures.csv")
          // night = (("hour", "temp"), ("20:00", "2.1"), ...)

          #table(columns: 2, ..night-data.flatten())

          // compute with the values
          #let temperatures = night-data.slice(1)
            .map(row => float(row.at(1)))
          Coldest: #calc.min(..temperatures) °C
          ```
        ]
      ]
      #small-note[`..` unpacks a list into separate arguments, like `*` in Python.]
    ],
    align(center + top)[
      #let csv-data = csv("data/night-temperatures.csv")
      #let json-data = json("data/data.json")

      #let temperatures = csv-data.slice(1).map(row => float(row.at(1)))
      #let average-temperature = calc.round(temperatures.sum() / temperatures.len(), digits: 1)

      YouTube Channel: #json-data.youtube_channel

      #table(
        columns: 2,
        stroke: none,
        inset: (x: 16pt, y: 5pt),
        align: (center, right),
        fill: (_, row) => if row == 0 { accent-color.transparentize(70%) },
        ..csv-data.flatten(),
      )
      #v(0.5em)
      Coldest: *#calc.min(..temperatures) °C* \
      Average: *#average-temperature °C* \
    ],
  )
]

// ----------------------------------------------------------------------------
//  10. QR-CODES
// ----------------------------------------------------------------------------
#slide[
  = QR-Codes
  Perfect for the last slide of a talk: your code, your paper, your socials. Import the `cades` package and give `qr-code` a link. Keep a white background behind it, most phones can't scan a QR code on a dark slide.
  #grid(
    columns: (1fr, 2fr),
    column-gutter: 0.5cm,
    align: top,
    code-window("main.typ")[
      ```typ
      #import "@preview/cades:0.3.1": qr-code

      #box(fill: white, inset: 8pt,
        qr-code("https://typst.app",
                width: 4cm))

      // or with the helper:
      #qr-card([Typst], "https://typst.app")
      ```
    ],
    grid(
      columns: 3,
      column-gutter: 0.5cm,
      qr-card([GitHub YounesLab], "https://github.com/Younes-Toumi"),
      qr-card([YouTube YounesLab], "https://www.youtube.com/@YounesLab"),
      qr-card([Support Me (ദ്ദി˙ᗜ˙)], "https://buymeacoffee.com/youneslab"),
    ),
  )
]

// ----------------------------------------------------------------------------
//  11. PRESENTER-MODE
// ----------------------------------------------------------------------------
#slide[
  = Presenter-Mode
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 2cm,
    [
      *Speaker notes* are text only you can see while presenting. Write them with `#speaker-note[...]` anywhere inside a slide.
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #slide[
            = My slide
            The audience sees this.
            #speaker-note[Don't forget the demo!]
          ]
          ```
        ]
      ]
      #key-box[Keep `show-speaker-notes = false` for the PDF you send to people.]
    ],
    [
      To see the notes, set `show-speaker-notes` to `true` at the top of the file. That changes this setting of the theme:
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #show: simple-theme.with(
            config-common(
              show-notes-on-second-screen: right,
            ),
          )
          ```
      ]
      ]
      Every page becomes twice as wide: the slide on the left, your notes on the right. pympress shows the left half to the audience and the notes only to you.

      #small-note[This slide has a speaker note. Turn the setting on to see it.]
    ],
  )
  #speaker-note[
    These notes are only visible when `show-speaker-notes = true`. pympress detects the notes on the right half by itself.
  ]
]

#slide[
  == Step by Step with `#pause`
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 2cm,
    [
      `#pause` hides everything after it until the next click. Each step becomes its own PDF page, so it works in any PDF viewer.
      #align(center)[
        #code-window("main.typ")[
          ```typ
          #slide[
            First point
            #pause
            Second point, on the next click
            #pause
            Third point
          ]
          ```
        ]
      ]
      #small-note[Use it to build up an argument, or to hide the answer to a question you ask the audience.]
    ],
    align(horizon)[
      #key-box[First point]
      #pause
      #key-box[Second point, on the next click]
      #pause
      #key-box[Third point]
    ],
  )
]

// ----------------------------------------------------------------------------
//  12. EXPORTING TO PDF AND PRESENTING
// ----------------------------------------------------------------------------
#slide[
  = Exporting to PDF and Presenting
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 2cm,
    [
      *From VS Code:* click *Export PDF* above the first line of the file (Tinymist).

      *From the terminal:*
      #align(center)[
        #code-window("terminal")[
          ```bash
          # compile once
          ~$ typst compile template.typ slides.pdf

          # recompile every time you save
          ~$ typst watch template.typ slides.pdf
          ```
        ]
      ]
      #small-note[If a package can't be found, check your internet connection: Typst downloads
        packages the first time you use them.]
    ],
    [
      *Present with pympress*, a free presenter console written in Python:
      #align(center)[
        #code-window("terminal")[
          ```bash
          ~$ pip install pympress
          ~$ pympress slides.pdf
          ```
        ]
      ]
      The audience sees the slide, you see the current and next slide, a timer and your notes.

      #align(center, table(
        columns: 2,
        stroke: none,
        inset: (x: 14pt, y: 5pt),
        fill: (_, row) => if row == 0 { accent-color.transparentize(70%) },
        [*key*], [*action*],
        [F], [fullscreen],
        [Z / U], [zoom in / zoom out],
        [H], [highlight on the slide],
      ))
    ],
  )
]

#slide[
  #unnumbered-heading[Your Turn]
  #v(1fr)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1.2em,
    key-box[*1. Make it yours* \ Change the title, colors and font in "YOUR SETTINGS" at the top of the file.],
    key-box[*2. Clear the slides* \ Delete the example slides, keep the "HELPERS" part. Copy a slide whenever you need a new one.],
    key-box[*3. Present* \ Export the PDF, turn on `show-speaker-notes` for your copy, and open it with pympress.],
  )
  #v(1fr)
  #align(center, small-note[Made with Typst + Touying | Younes Lab])
  #v(1fr)
]

#focus-slide(
  background: background-color
)[
  #v(1fr)
  #set par(justify: false) // makes text look cleaner
  #align(center+horizon)[
    
    #line(length: 100%, stroke: text-color + 5pt)
    #text(size: 60pt, fill: text-color)[Thanks for going through the slides!]
    #line(length: 100%, stroke: text-color + 5pt)
  ]
  #v(1fr)
  #text(size: 20pt, fill: text-color)[This has been Younes, annnnd ... peace!]

]
