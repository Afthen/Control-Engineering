// Shared MEENG414 - ME Lab 2 report layout.
// Based on the repository's compiled Experiment 10 page geometry and typography.
#let report(doc, experiment: "Experiment", title: "Laboratory Report") = {
  set page(
    paper: "a4",
    margin: 2cm,
    background: place(
      top + left,
      dx: 1cm,
      dy: 1cm,
      rect(
        width: 100% - 2cm,
        height: 100% - 2cm,
        stroke: 1pt,
      )
    )
  )
  set text(
    font: "Libertinus Serif",
    stretch: 50%,
    size: 12pt,
  )
  set par(
    justify: false,
    leading: 0.65em,
  )
  set table(
    stroke: 0.6pt,
    inset: 5pt,
    align: left + top,
  )

  align(center)[
    *MEENG414 - M.E. Laboratory 2*

    *#experiment*

    *#title*
  ]

  table(
    columns: 3,
    align: (left + top),
    [Malgapo, Mark Justin],
    [Eulogio "Amang" Rodriguez Institute of Science and Technology],
    [#experiment],
    [BSME 4A],
    [Control Engineering],
    [December 11, 2026],
  )

  set align(left)
  doc
}
