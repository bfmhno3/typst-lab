#set page(width: auto, height: auto, margin: 12pt)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), size: 12pt)

#let sample = [中文Typst排版2026年，数字100%。]

#grid(
  columns: 2,
  gutter: 1em,
  row-gutter: 0.8em,
  align: left + horizon,
  [`auto`], text(cjk-latin-spacing: auto, sample),
  [`none`], text(cjk-latin-spacing: none, sample),
  [`strong`], text(weight: "bold", sample),
  [`light`], text(weight: 300, sample),
)
