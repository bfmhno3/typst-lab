// A stroke is paint + thickness + dash + cap + join, or a dictionary.
#let blue = rgb("#1f4e9c")
#let ln(s) = line(length: 8em, stroke: s)

#ln(1pt + blue) // shorthand: length + color
#ln((paint: blue, thickness: 3pt, cap: "round"))
#ln((paint: blue, thickness: 2pt, dash: "dashed"))
#ln((paint: blue, thickness: 2pt, dash: "dotted"))
#ln((paint: blue, thickness: 2pt, dash: (array: (6pt, 3pt, 1pt, 3pt))))
#ln((paint: gradient.linear(red, blue), thickness: 4pt))

// Per-side strokes on a rect; `none` hides a side.
#rect(
  width: 8em,
  height: 3em,
  stroke: (top: 2pt + blue, bottom: 2pt + blue, rest: 0.5pt + luma(150)),
)
// `join` matters on sharp corners.
#polygon(
  stroke: (paint: blue, thickness: 6pt, join: "round"),
  (0pt, 30pt),
  (30pt, 0pt),
  (60pt, 30pt),
)
// A stroke value is inspectable.
#assert.eq((1pt + blue).thickness, 1pt)
