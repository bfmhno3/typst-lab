// `tiling` repeats a cell to fill a shape (patterns).
#let blue = rgb("#1f4e9c")

// Diagonal hatching.
#let hatch = tiling(size: (8pt, 8pt))[
  #place(line(start: (0%, 100%), end: (100%, 0%), stroke: 0.8pt + blue))
]
// Dots, with `spacing` between cells.
#let dots = tiling(size: (10pt, 10pt), spacing: (4pt, 4pt))[
  #align(center + horizon, circle(radius: 2pt, fill: blue))
]
// Tilings take a relative frame: `parent` makes them align across shapes.
#let grid-cell = tiling(size: (12pt, 12pt), relative: "parent")[
  #rect(width: 100%, height: 100%, stroke: 0.4pt + luma(150))
]

#grid(
  columns: 3,
  gutter: 1em,
  rect(width: 6em, height: 4em, fill: hatch, stroke: blue),
  rect(width: 6em, height: 4em, fill: dots),
  rect(width: 6em, height: 4em, fill: grid-cell),
)
