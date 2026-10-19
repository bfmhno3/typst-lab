#set page(width: auto, height: auto, margin: 12pt)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), size: 10pt)

#let cell(fill, body) = rect(
  width: 100%,
  height: 100%,
  fill: fill.lighten(70%),
  stroke: 0.5pt,
  align(center + horizon, body),
)

#grid(
  columns: (2cm, 4cm, 2cm),
  rows: (1cm, 3cm, 1cm),
  gutter: 3pt,
  grid.cell(colspan: 3, cell(blue)[header]),
  cell(red)[`auto`\ 2cm],
  cell(green)[正文 `1fr`],
  cell(red)[侧栏],
  grid.cell(colspan: 3, cell(blue)[footer]),
)
