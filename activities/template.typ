#let worksheet(body) = {
  set page(paper: "a4", margin: 20mm)
  // Libertinus Serif is bundled with Typst, so builds do not depend on host fonts.
  // Pin the line-box edges to the font's ascender/descender metrics so bold runs
  // cannot enlarge individual lines and disturb the paragraph rhythm.
  set text(
    font: "Libertinus Serif",
    size: 12pt,
    fill: black,
    top-edge: "ascender",
    bottom-edge: "descender",
  )
  // Leading is the baseline-to-baseline gap; keep it consistent for all runs.
  set par(leading: 0.7em, spacing: 0.8em)
  set block(spacing: 0.8em)
  show heading: set block(above: 0.8em, below: 0.8em)
  set heading(numbering: none)
  set table(inset: 0.5em, stroke: 0.075em)
  body
}

#let ans(x) = text(fill: black, weight: "regular")[#x]

// Reusable section heading; content remains breakable and flows naturally.
#let section(body) = block(above: 1.5em, below: 0.75em)[#body]

// One editable reproduction of the original three-column, two-row header.
#let header(act) = [
  #table(
    columns: (1fr, 2.1fr, 1fr),
    stroke: 0.6pt + black,
    inset: (x: 5pt, y: 4pt),
    [*Name:* #line(length: 65%)],
    [*Eulogio "Amang" Rodriguez Institute of Science and Technology*],
    table.cell(rowspan: 2)[*ACTIVITY #act* \\ *Date:* #line(length: 60%)],
    [*Yr/Sec:* #line(length: 60%)],
    [*Subject:* #line(length: 70%)],
  )
]

#let ruled(n) = {
  for i in range(n) {
    line(length: 100%, stroke: 0.05em + black)
  }
}
