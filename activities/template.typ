#let worksheet(body) = {
  set page(paper: "a4", margin: 20mm)
  // Fixed text metrics keep bold runs on the same baseline and leading as regular text.
  set text(font: "Arial", size: 12pt, fill: black, top-edge: "ascender", bottom-edge: "descender")
  set par(leading: 1em, spacing: 0.8em)
  set block(spacing: 0.8em)
  show heading: set block(above: 0.8em, below: 0.8em)
  set heading(numbering: none)
  set table(inset: 0.5em, stroke: 0.075em)
  body
}

#let ans(x) = text(fill: black, weight: "regular")[#x]

// Editable four-field student information table; all fields remain writable.
#let header() = [
  #table(
    columns: (1fr, 1fr),
    stroke: 0.6pt + black,
    inset: (x: 6pt, y: 5pt),
    [Name: #line(length: 75%)], [Year: #line(length: 75%)],
    [School: #line(length: 75%)], [Subject: #line(length: 75%)],
  )
]

#let ruled(n) = {
  for i in range(n) {
    line(length: 100%, stroke: 0.05em + black)
  }
}
