// Built-in shapes: rect, square, circle, ellipse, line, polygon.
#import "@local/xuan:0.1.0": *
#set text(font: fonts.sans, size: 10pt)
#let blue = rgb("#1f4e9c")
#let tint = rgb("#cfe0f5")

#grid(
  columns: 3,
  gutter: 1.2em,
  rect(width: 4em, height: 2.5em, fill: tint, stroke: blue),
  // `radius` rounds corners; a dictionary sets each corner.
  rect(
    width: 4em,
    height: 2.5em,
    fill: tint,
    radius: (top-left: 8pt, bottom-right: 8pt),
  ),
  // `square` is a rect whose `size` fixes both sides.
  square(size: 2.5em, fill: tint, stroke: blue),
  circle(radius: 1.2em, fill: tint, stroke: blue),
  ellipse(width: 4em, height: 2.5em, fill: tint, stroke: blue),
  // A shape can hold content; `inset` pads it.
  rect(fill: tint, inset: 8pt)[文字],
  line(length: 4em, stroke: 2pt + blue),
  line(start: (0pt, 0pt), end: (4em, 2em), stroke: 1pt),

  polygon(
    fill: tint,
    stroke: blue,
    (0pt, 2.5em),
    (1.5em, 0pt),
    (3em, 2.5em),
  ),
)
// Shapes are ordinary content: they have a type and can be inspected.
#assert.eq(repr(rect().func()), "rect")
