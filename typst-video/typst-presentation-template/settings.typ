// ======================================================================
//  settings  (values you change, and the header and footer)
// ======================================================================


#import "@preview/touying:0.8.0": *       // the presentation package (for `utils`)

#let presentation-title = [A Template That Explains Itself]
#let presentation-subtitle = [Making Presentations with Typst]
#let author-name = [YounesLab]
#let footer-text = [YounesLab | Making Presentations with Typst]


// cool looking
#let background-color = rgb("#120f30")   // slide background
#let text-color = rgb("#ffffff")         // normal text
#let accent-color = rgb("#8b7cf6")       // headings, box borders
#let highlight-color = rgb("#f5b942")    // links, references, emphasis
#let muted-text-color = rgb("#a9a6c9")   // side notes, header, footer
#let body-font = "Ubuntu Mono"
#let body-font-size = 16pt

// boring standard..
// #let background-color = rgb("#ffffff")   // slide background
// #let text-color = rgb("#000000")         // normal text
// #let accent-color = rgb("#000000")       // headings, box borders
// #let highlight-color = rgb("#f5b942")    // links, references, emphasis
// #let muted-text-color = rgb("#595959")   // side notes, header, footer
// #let body-font = "New Computer Modern"
// #let body-font-size = 16pt

// Presenter mode (see section "Presenter-Mode").
//   false: normal slides, the version you share with people.
//   true:  every page gets your speaker notes on its right half, for pympress.
#let show-speaker-notes = false


// The thin line at the top of every slide, showing the current section.
#let slide-header(self) = {
  set align(left)
  pad(top: 8pt, bottom: 4pt, text(size: 12pt, fill: muted-text-color, utils.display-current-heading(level: 1)))
  line(length: 100%, stroke: muted-text-color.transparentize(50%) + 0.75pt)
}

// The line at the bottom of every slide: your footer text and the slide number.
#let slide-footer(self) = {
  set text(size: 10pt, fill: muted-text-color)
  v(-2mm) // pushes content
  line(length: 100%, stroke: muted-text-color.transparentize(50%) + 0.75pt)
  grid(
    columns: (1fr, auto, 1fr),
    align: (left, center, right),
    footer-text,
    [],
    context [#utils.slide-counter.display() / #utils.last-slide-number],
  )
}
