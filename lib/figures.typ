#let list-of-figures() = {
  set page(
    numbering: "i",
    number-align: right,
  )

  heading(level: 1, numbering: none)[List of figures]

  v(1em)

  // Set text size for outline entries
  set text(size: 12pt)

  // Add spacing between entries
  show outline.entry: it => {
    v(12pt, weak: true)
    it
  }

  outline(
    title: none,
    target: figure.where(kind: image),
  )

  pagebreak()
}
