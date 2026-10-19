// `curve` draws paths from components: move, line, quad, cubic, close.
#let blue = rgb("#1f4e9c")

// A closed triangle.
#curve(
  fill: rgb("#cfe0f5"),
  stroke: blue,
  curve.move((0pt, 40pt)),
  curve.line((30pt, 0pt)),
  curve.line((60pt, 40pt)),
  curve.close(),
)

#v(1em)
// A cubic Bezier: start, two control points, end.
#curve(
  stroke: 2pt + blue,
  curve.move((0pt, 40pt)),
  curve.cubic((20pt, -10pt), (60pt, 90pt), (80pt, 40pt)),
)

#v(1em)
// A quadratic Bezier; `relative: false` makes the control point absolute.
#curve(
  stroke: 2pt + blue,
  curve.move((0pt, 30pt)),
  curve.quad((30pt, -20pt), (60pt, 30pt), relative: false),
)
