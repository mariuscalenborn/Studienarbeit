#let cert(..names) = {
  pagebreak()

  // Convert names to array
  let name_array = names.pos()

  // Determine if singular or plural
  let pronoun = if name_array.len() == 1 { "I" } else { "we" }
  let verb = if name_array.len() == 1 { "confirm" } else { "confirm" }

  // Join names with commas and "and"
  let name_list = if name_array.len() == 1 {
    name_array.at(0)
  } else if name_array.len() == 2 {
    name_array.at(0) + " and " + name_array.at(1)
  } else {
    let last = name_array.last()
    let rest = name_array.slice(0, -1).join(", ")
    rest + ", and " + last
  }

  [
    *Certification*

    By submitting this work, #pronoun, #name_list, #verb that #pronoun have completed it independently and without unauthorised aids or assistance from third parties. All passages that originate from publications, either in terms of content or wording, are clearly marked. #pronoun further declare that #pronoun have identified all parts of the paper that were originally created by text-generating software or substantially influenced in their meaning by such software (e.g. as direct quotations). This declaration also includes all tables, sketches, drawings, illustrations and other elements contained in the paper.

    \

    This work has not been submitted to any examination authority in the same or a similar form and has not yet been published. #pronoun #(if name_array.len() == 1 { "am" } else { "are" }) aware that the work will be stored electronically and can be checked for violations of this declaration with the aid of software. #pronoun #(if name_array.len() == 1 { "am" } else { "are" }) also aware that if #pronoun submit a false declaration, the examination will be deemed failed. Furthermore, the content of the work shall not be made accessible to third parties without #(if name_array.len() == 1 { "my" } else { "our" }) express permission.

    #v(6em)
  ]

  // Create signature table for each name
  for name in name_array {
    table(
      align: center,
      columns: (1fr, 1fr, 1fr),
      stroke: none,
      [], [], [],
      table.cell(stroke: (bottom: black))[],
      [],
      table.cell(stroke: (bottom: black))[],
      [#align(left)[Place, Date]],
      [],
      [#align(left)[Signature #if name_array.len() == 1 {} else { [(#name)] }]],
    )
    v(3em)
  }
}
