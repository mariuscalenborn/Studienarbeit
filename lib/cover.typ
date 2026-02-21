#let cover(
  title: "Title",
  subtitle: "[Guidelines for writing theses and papers]",
  weeks: "XX",
  degree: "(state your full degree)",
  thesis-type: "thesis",
  submitted-date: "(Date of submission)",
  author-name: "(First and last name)",
  birth-place: "(Place of birth)",
  supervisor1: "John Doe",
  supervisor2: "Foo Bar",
  left-logo: "../media/UPBlogo.png",
  right-logo: "../media/ISSlogo.png",
) = {
  // Page setup ONLY for this page
  set page(
    paper: "a4",
    margin: (
      left: 0.98in,
      right: 0.98in,
      top: 0.69in,
      bottom: 0.30in,
    ),
  )

  // Left logo positioned at top-left
  place(
    top + left,
    dx: 0cm,
    dy: 0cm,
    image(left-logo, height: 0.56in),
  )

  // Right logo positioned at top-right
  place(
    top + right,
    dx: 0cm,
    dy: 0.3cm,
    image(right-logo, height: 0.47in),
  )

  v(1fr) // Push content to center

  // Title section (centered)
  align(center)[
    #text(size: 14pt, weight: "bold")[#title]

    #text(size: 12pt)[#subtitle]

    #v(2cm)

    #weeks weeks (length of time it took to complete) #thesis-type as part of the \
    #degree degree at the University of Paderborn/ Seminar paper on...
  ]

  v(1fr) // Push table to bottom

  // Bottom table with borders
  table(
    columns: (1fr, 1fr),
    stroke: 0pt,
    inset: 8pt,

    [Submitted on: #submitted-date], [],
    [By: #author-name], [Supervisor 1: #supervisor1],
    [From: #birth-place], [Supervisor 2: #supervisor2],
  )

  v(2.5cm)

  pagebreak()
}
