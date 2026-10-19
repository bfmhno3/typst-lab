// Two third-party packages, pinned: CeTZ for a diagram, Lilaq for a plot.
#import "@preview/cetz:0.5.2": canvas, draw
#import "@preview/lilaq:0.6.0" as lq
#import "@local/xuan:0.1.0": *

#set page(paper: "a4", margin: 2.5cm)
#set text(font: fonts.serif, lang: "zh", size: 11pt)
#set par(justify: true, first-line-indent: (amount: 2em, all: true))

= 生态示例

== CeTZ：编译流水线

#let stage(pos, name, label) = {
  draw.rect(
    (pos.at(0) - 1, -0.6),
    (pos.at(0) + 1, 0.6),
    name: name,
    fill: rgb("#cfe0f5"),
    stroke: 0.8pt + rgb("#1f4e9c"),
    radius: 0.15,
  )
  draw.content(name, text(font: fonts.sans, size: 9pt, label))
}

#align(center, canvas({
  stage((0, 0), "parse", [解析])
  stage((3.2, 0), "eval", [求值])
  stage((6.4, 0), "layout", [排版])
  stage((9.6, 0), "export", [导出])
  draw.line("parse.east", "eval.west", mark: (end: ">"))
  draw.line("eval.east", "layout.west", mark: (end: ">"))
  draw.line("layout.east", "export.west", mark: (end: ">"))
}))

== Lilaq：阻尼振荡

#let rows = csv("data/damped.csv", row-type: dictionary)
#let ts = rows.map(r => float(r.t))
#let ys = rows.map(r => float(r.y))

#align(center, lq.diagram(
  width: 10cm,
  height: 5cm,
  xlabel: $t$,
  ylabel: $e^(-0.3 t) cos 2 t$,
  lq.plot(ts, ys, mark: none, stroke: 1.2pt + rgb("#1f4e9c")),
))
