// A small gallery: shapes, a gradient, a tiling and a dashed stroke.
#set page(width: auto, height: auto, margin: 12pt)
#let blue = rgb("#1f4e9c")
#let hatch = tiling(size: (8pt, 8pt))[
  #place(line(start: (0%, 100%), end: (100%, 0%), stroke: 0.8pt + blue))
]

#grid(
  columns: 4,
  gutter: 14pt,
  rect(width: 60pt, height: 40pt, fill: rgb("#cfe0f5"), stroke: blue),
  circle(radius: 20pt, fill: gradient.radial(white, blue)),
  rect(width: 60pt, height: 40pt, fill: hatch, stroke: blue),
  polygon(
    fill: rgb("#f5d9cf"),
    stroke: (paint: blue, thickness: 2pt, dash: "dashed"),
    (0pt, 40pt),
    (30pt, 0pt),
    (60pt, 40pt),
  ),
)
