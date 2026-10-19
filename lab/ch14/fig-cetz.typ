// CeTZ: the compile pipeline as boxes and arrows.
#import "@preview/cetz:0.5.2": canvas, draw
#import "@local/xuan:0.1.0": fonts

#set page(width: auto, height: auto, margin: 12pt)
#set text(font: fonts.sans, size: 9pt, lang: "zh")

#let stage(x, name, label) = {
  draw.rect(
    (x - 1, -0.6),
    (x + 1, 0.6),
    name: name,
    fill: rgb("#cfe0f5"),
    stroke: 0.8pt + rgb("#1f4e9c"),
    radius: 0.15,
  )
  draw.content(name, label)
}

#canvas({
  stage(0, "parse", [解析])
  stage(3.2, "eval", [求值])
  stage(6.4, "layout", [排版])
  stage(9.6, "export", [导出])
  for (a, b) in (("parse", "eval"), ("eval", "layout"), ("layout", "export")) {
    draw.line(a + ".east", b + ".west", mark: (end: ">"))
  }
})
