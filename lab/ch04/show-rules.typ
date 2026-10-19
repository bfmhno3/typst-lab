#set page(width: 14cm, height: auto, margin: 1cm)

// `show <selector>: set ...` restyles matching elements.
#show heading: set text(fill: blue)
#show heading.where(level: 1): set text(size: 1.4em)

// `show <selector>: it => ...` replaces them with new content.
#show strong: it => text(fill: red, it.body)
#show "Typst": it => box(fill: yellow.lighten(60%), it)
#show regex("\d+%"): it => text(fill: green, weight: "bold", it)

= 标题一
== 标题二
这里有 *不再加粗但变红* 的文字，提到 Typst，完成度 80%。

// Wrapping a function as a show rule: the usual template shape.
#let boxed(body) = {
  set text(size: 0.9em)
  block(stroke: 0.5pt, inset: 8pt, body)
}
#show: boxed
整段内容都被 `boxed` 包住。
