#set page(width: 14cm, height: auto, margin: 1cm)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"))

// Track sizes: auto fits content, a length is fixed, `fr` shares the rest.
#grid(
  columns: (auto, 3cm, 1fr),
  rows: (auto, 1cm),
  gutter: 4pt,
  stroke: 0.4pt,
  inset: 5pt,
  align: (left, center, right),
  [auto], [3cm], [1fr],
  grid.cell(colspan: 2)[跨两列], [右],
)

// `fill` and `align` accept functions of (column, row).
#grid(
  columns: (1fr,) * 4,
  fill: (x, y) => if calc.odd(x + y) { luma(235) },
  inset: 6pt,
  ..range(8).map(i => [#i]),
)

// `columns` splits the page flow instead.
#columns(2, gutter: 1em)[
  #lorem(30)
  #colbreak()
  第二栏。
]
