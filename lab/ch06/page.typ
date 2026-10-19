// `page` is a set-rule target: size, margins, header, footer, numbering.
#set page(
  paper: "a5",
  margin: (x: 2cm, top: 2.5cm, bottom: 2cm),
  binding: left,
  header: context [
    #set text(size: 9pt)
    第 #counter(page).display() 页
    #h(1fr) `page` 演示
  ],
  footer: align(center, context counter(page).display("1 / 1", both: true)),
  numbering: "1",
  fill: rgb("#fffdf5"),
  background: place(center + horizon, text(60pt, fill: luma(240), "DRAFT")),
  bleed: 3mm,
)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"))

= 第一页

正文。#lorem(60)

#pagebreak()

= 第二页

`pagebreak` 强制换页；`pagebreak(weak: true)` 在已经是新页时不再多换一页。

#pagebreak(weak: true)

#set page(columns: 2)
= 双栏

#lorem(80)
#colbreak()
右栏从这里开始。#lorem(40)
