// One slide of examples/slides, rendered as a PNG figure.
#import "@local/xuan:0.1.0": *

#set page(width: auto, height: auto, margin: 12pt)
#set text(font: fonts.sans, size: 14pt, lang: "zh")

#rect(
  width: 20em,
  height: 11.25em,
  stroke: 0.6pt + luma(160),
  inset: 1.2em,
)[
  #text(size: 1.4em, weight: "bold")[三种模式]
  #v(0.6em)
  - 标记模式：默认，写正文
  - 代码模式：`#` 进入，写逻辑
  - 数学模式：`$ ... $`，写公式
  #place(bottom + left, dy: 0.6em, rect(
    width: 33%,
    height: 2pt,
    fill: rgb("#1f4e9c"),
    stroke: none,
  ))
]
