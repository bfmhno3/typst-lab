#set page(width: auto, height: auto, margin: 12pt)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), lang: "zh")

#let src = "= 标题\n*粗体* _斜体_ `code`\n- 项一\n+ 编号一\n/ 术语: 说明"

#grid(
  columns: 2,
  gutter: 1.5em,
  align: horizon,
  raw(src, lang: "typ", block: true),
  block(width: 6cm, eval(src, mode: "markup")),
)
