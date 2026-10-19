// ref, supplements, link, footnote, quote, divider, emph/strong rules.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

= 引用

== 小节 <sec-a>

@sec-a 引用标题，需要 `set heading(numbering: ...)`；
`@sec-a[章节]` 可换补充词：@sec-a[章节]。
#link("https://typst.app")[外部链接]、#link(<sec-a>)[内部链接]。
脚注示例#footnote[脚注文字自动编号。]。

#quote(block: true, attribution: [Knuth])[
  Premature optimization is the root of all evil.
]

#divider()

// Restyle emphasis: no italics for CJK, a coloured underline for strong.
#show emph: set text(style: "normal", fill: rgb("#8a3"))
#show strong: it => underline(offset: 2pt, it)
_强调_与*加粗*被重写了。
