#set page(width: 14cm, height: auto, margin: 1cm)

// A set rule changes defaults from this point to the end of its scope.
#set text(size: 11pt, lang: "zh")
#set par(justify: true, leading: 0.8em)
正文使用 11pt。

#[
  // Inside a content block the rule ends at the closing bracket.
  #set text(fill: blue, size: 14pt)
  这一段是蓝色 14pt。
]

回到 11pt。

// A conditional set rule.
#let draft = true
#set text(fill: red) if draft
草稿状态下整篇变红。

// Rules fold: `stroke` of a table merges with the previous set rule.
#set table(stroke: 0.5pt, inset: 6pt)
#set table(fill: (x, y) => if y == 0 { luma(230) })
#table(
  columns: 2,
  [名称], [值],
  [alpha], [0.05],
)

// Set rules also work on numbering.
#set heading(numbering: "一、")
= 第一节
= 第二节
