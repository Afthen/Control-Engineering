#let worksheet(body) = {
  set page(paper: "a4", margin: 20mm)
  set text(font: "Arial", size: 12pt, fill: black)
  set par(leading: 1.5em, spacing: 1em)
  set block(spacing: 1em)
  show heading: set block(above: 1em, below: 1em)
  set heading(numbering: none)
  set table(inset: 0.5em, stroke: 0.075em)
  body
}

#let ans(x) = text(fill: black, weight: "regular")[#x]

#let header(act) = [
  #table(
    columns: (1fr, 2.1fr, 1fr),
    [Name: #line(length: 90%)], [Eulogio "Amang" Rodriguez Institute of Science and Technology], [ACTIVITY #act \\ Date: #line(length: 90%)],
    [Yr/Sec: #line(length: 90%)], [Subject: #line(length: 90%)], [],
  )
]

#let ruled(n) = {
  for i in range(n) {
    line(length: 100%, stroke: 0.05em + black)
  }
}
