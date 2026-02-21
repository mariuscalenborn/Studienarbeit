#import "lib/cover.typ": cover
#import "lib/toc.typ": table-of-contents
#import "lib/abbreviations.typ": abbr, list-of-abbreviations
#import "lib/figures.typ": list-of-figures
#import "lib/tables.typ": list-of-tables
#import "lib/certification.typ": cert

#set par(leading: 1.3em)
#set block(spacing: 2em)
#set text(font: "Liberation Sans")
#show heading: set block(above: 2em, below: 1.6em)

// Use the cover page
#cover(
  title: "My Thesis Title",
  subtitle: "[Guidelines for writing theses and papers]",
  weeks: "12",
  degree: "Master of Science",
  thesis-type: "thesis",
  submitted-date: "January 15, 2025",
  author-name: "John Smith",
  birth-place: "Berlin, Germany",
  supervisor1: "Prof. Dr. Jane Doe",
  supervisor2: "Dr. Max Mustermann",
)

#pagebreak()

// Regular page setup for rest of document
#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 3cm),
  numbering: "1",
  number-align: right,
)

#table-of-contents()
#list-of-abbreviations(
  entries: (
    (abbr: "MISQ", meaning: "Management of Information Systems"),
    (abbr: "ISR", meaning: "Information Systems Research"),
    (abbr: "AVE", meaning: "Average Variance Extracted"),
    (abbr: "CR", meaning: "Composite Reliability"),
    (abbr: "e.g.", meaning: "exempli gratia"),
    (abbr: "et al.", meaning: "et alii"),
    (abbr: "IT", meaning: "Information Technology"),
    (abbr: "ITIL", meaning: "IT Infrastructure Library"),
    (abbr: "CobiT", meaning: "Control Objectives for Information and Related Technology"),
  ),
)
#list-of-figures()
#list-of-tables()

// Reset page numbering for main content
#set page(numbering: "1")
#counter(page).update(1)

// Set text size for document
#set text(size: 12pt)

// Enable heading numbering
#set heading(numbering: "1.1")

// Style level 1 headings (14pt)
#show heading.where(level: 1): it => {
  set text(size: 14pt, weight: "bold")
  v(1em)
  it
  v(0.5em)
}

// Style level 2 headings (12pt)
#show heading.where(level: 2): it => {
  set text(size: 12pt, weight: "bold")
  v(0.8em)
  it
  v(0.4em)
}

= Structure of academic papers

A thesis or paper normally consists the following parts:

- Cover page
- Table of contents
- List of abbreviations (if necessary)
- List of figures (if necessary)
- List of symbols (if necessary)
- Text
- Appendix (if necessary)
- References
- Other sources (if necessary)
- Handout
== Introduction

Some text... "Here is an Example of how to integrate Citation" @Ackoff.1961

== Basics (groundwork and definitions)

More text...

= Formal requirements

Content here...

The #abbr("IT") department uses #abbr("ITIL") frameworks.

= Some Pictures


#figure(
  image("media/graph-svgrepo-com.svg", width: 50%),
  caption: [Transactional model of stress  [Galluch et al. 2015, p. 3; Lazarus & Folkman 1984, p. 19; Ragu-Nathan et al. 2008, p. 419]],
) <fig:stress-model>

= Table examples

#figure(
  table(
    columns: 2,
    [Statistic], [Value],
    [Mean], [4.5],
    [SD], [1.2],
  ),
  caption: [Descriptive sample statistics [own research]],
) <tab:statistics>


#pagebreak()
#heading(numbering: none)[References]

#bibliography("references.bib", title: none, style: "american-psychological-association")

#cert("Max Mustermann", "someo one else")
