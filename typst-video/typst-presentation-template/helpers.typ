// ======================================================================
// helpers (your own presets, made with #let)
// ======================================================================

// Small grey text for side comments.
// Use: #small-note[This is a side comment]


#import "settings.typ": *                 // colors and fonts used by the helpers
#import "@preview/cades:0.3.1": qr-code   // QR codes (see section "QR-Codes")


#let small-note(body) = text(size: 13pt, fill: muted-text-color, body)

// A highlighted box for the one idea people should remember.
// Use: #key-box[Remember this!]   or   #key-box(width: 60%)[Remember this!]
#let key-box(body, width: 100%) = block(
  width: width,
  fill: accent-color.transparentize(85%),   // see-through version of the accent color
  stroke: accent-color + 1.5pt,             // border: color + thickness
  inset: 12pt,                              // space between border and text
  radius: 10pt,                             // rounded corners
  body,
)

// A code box that looks like an editor window: three dots, a file name, the code.
// Use: #code-window("main.py")[```py print("hi") ```]
// Add `show-line-numbers: true` to number the lines.
// It is a `block` (not a `box`) so it always takes a full line of its own.
#let code-window(file-name, code, show-line-numbers: false) = block(
  breakable: false,   // never split a code window across two pages
  fill: rgb("#080808").transparentize(80%),
  stroke: muted-text-color + 1pt,
  inset: 10pt,
  radius: 10pt,
)[
  #set text(size: 16pt)
  #show raw.line: line => if show-line-numbers {
    box(width: 1.2em, align(right, text(fill: muted-text-color, size: 12pt)[#line.number]))
    h(0.8em)
    line.body
  } else { line }
  // a grid with two rows: the window bar on top, the code below
  #grid(
    rows: 2,
    align: (left+top, left+bottom),
    row-gutter: 10pt,
    // the window bar is itself a grid with two columns: the dots, then the file name
    grid(
      columns: 2,
      column-gutter: 16pt,
      align: horizon,
      [#text(fill: rgb("#ff5f56"))[●] #text(fill: rgb("#ffbd2e"))[●] #text(fill: rgb("#27c93f"))[●]],
      text(size: 12pt, fill: muted-text-color, file-name),
    ),
    code,
  )
]

// A QR code on a white card with a label above and the link below.
// Use: #qr-card([GitHub], "https://github.com")
#let qr-card(label, url, size: 4.2cm) = align(center, stack(
  dir: ttb,
  spacing: 10pt,
  text(weight: "bold", label),
  box(fill: white, inset: 8pt, radius: 10pt, qr-code(url, width: size)),
  small-note(url),
))

// A level-1 heading without a number that doesn't appear in the outline.
// Use: #unnumbered-heading[Thanks for watching!]
#let unnumbered-heading(title) = heading(level: 1, numbering: none, outlined: false, title)

