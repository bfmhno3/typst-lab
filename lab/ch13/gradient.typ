// Three gradient kinds, all usable wherever a fill or stroke is.
#let stops = (rgb("#1f4e9c"), rgb("#e7a33e"))
#let box(g) = rect(width: 8em, height: 4em, fill: g)

#grid(
  columns: 3,
  gutter: 1em,
  box(gradient.linear(..stops)), box(gradient.linear(..stops, angle: 45deg)),
  // Explicit stops: (color, position).
  box(gradient.linear((red, 0%), (white, 30%), (blue, 100%))),
  box(gradient.radial(..stops)),
  box(gradient.radial(..stops, center: (20%, 30%), radius: 80%)),

  box(gradient.conic(..stops)),
  // Interpolation space changes the midpoint: try oklab vs srgb.
  box(gradient.linear(red, blue, space: oklab)),
  box(gradient.linear(red, blue, space: rgb)),
  // A built-in map plus `.sharp` for banding.
  box(gradient.linear(..color.map.turbo)),
  box(gradient.linear(..stops).sharp(5)),
)

#let g = gradient.linear(..stops)
// `sample` reads a color back at a ratio (in the gradient space, oklab).
#assert.eq(rgb(g.sample(0%)).to-hex(), "#1f4e9c")
#assert.eq(g.stops().len(), 2)
