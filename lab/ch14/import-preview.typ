// `@preview` imports download the package on first use, then hit the cache.
#import "@preview/cetz:0.5.2": canvas, draw

#canvas(length: 1cm, {
  draw.circle((0, 0), radius: 0.6, fill: rgb("#cfe0f5"), name: "a")
  draw.circle((3, 0), radius: 0.6, fill: rgb("#f5d9cf"), name: "b")
  draw.line("a.east", "b.west", mark: (end: ">"))
})

// The version is part of the import: a new release never changes this file.
