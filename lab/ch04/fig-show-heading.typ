#set page(width: auto, height: auto, margin: 12pt)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), lang: "zh")

#let before = [
  = 标题
  正文。
]

#let styled = {
  show heading: it => block(
    width: 5cm,
    stroke: (bottom: 1pt + blue),
    inset: (bottom: 4pt),
    text(fill: blue, it.body),
  )
  before
}

#grid(
  columns: 2,
  gutter: 2em,
  align: top,
  block(width: 5cm, before), block(width: 5cm, styled),
)
