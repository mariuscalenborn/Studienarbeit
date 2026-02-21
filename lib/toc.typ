#let table-of-contents() = {
  set page(numbering: "i")

  text(size: 14pt, weight: "bold")[Table of Contents]

  v(3em)

  // Set text size for outline entries
  set text(size: 12pt)

  // Add spacing between entries and make level 1 bold
  show outline.entry.where(level: 1): it => {
    v(12pt, weak: true)
    text(weight: "bold")[#it]
  }

  show outline.entry.where(level: 2): it => {
    v(12pt, weak: true)
    it
  }

  outline(
    title: none,
    indent: 2em,
  )

  pagebreak()
}
