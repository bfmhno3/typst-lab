// Color spaces, color methods and built-in maps.
#let swatch(c) = box(width: 2.2em, height: 1.2em, fill: c)
#let row(name, ..cs) = [#name: #cs.pos().map(swatch).join(h(2pt)) \ ]

#row("rgb", rgb("#1f4e9c"), rgb(31, 78, 156), rgb(12%, 30%, 61%))
#row("luma", luma(0), luma(128), luma(230))
#row("oklab", oklab(70%, 0.1, 0.1), oklab(70%, -0.1, 0.1))
#row("oklch", oklch(70%, 0.15, 30deg), oklch(70%, 0.15, 200deg))
#row("cmyk", cmyk(100%, 50%, 0%, 20%))
#row("hsl", color.hsl(210deg, 70%, 40%))

// Methods return new colors; the original is unchanged.
#let base = rgb("#1f4e9c")
#row(
  "methods",
  base.lighten(40%),
  base.darken(30%),
  base.rotate(120deg),
  base.transparentize(60%),
  base.negate(),
)
// `mix` blends in a chosen space; `components` reads the numbers back.
#row("mix", color.mix(red, blue), color.mix(red, blue, space: oklab))
#assert.eq(luma(50%).components(alpha: false).len(), 1)
// `color.map` holds ready-made color arrays (here 9 stops), also usable in gradients.
#row("map", ..color.map.viridis)
