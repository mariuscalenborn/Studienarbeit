#let list-of-abbreviations(entries: ()) = {
  set page(
    numbering: "i",
    number-align: right,
  )

  heading(level: 1, numbering: none)[List of abbreviations]

  v(1em)

  table(
    columns: (3cm, 1fr),
    stroke: none,
    align: (left, left),
    inset: (x: 0pt, y: 8pt),
    column-gutter: 1em,
    ..entries
      .map(entry => (
        [#text(weight: "bold")[#entry.abbr]#label("abbr-" + entry.abbr)],
        entry.meaning,
      ))
      .flatten()
  )

  pagebreak()
}

// Helper function to use abbreviations in text
#let abbr(term) = {
  link(label("abbr-" + term))[#text()[#term]]
}
