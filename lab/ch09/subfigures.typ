// Subfigures: a figure whose body is a grid of figures of another kind.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

#let sub(caption) = figure(
  kind: "subfigure",
  numbering: "(a)",
  supplement: [],
  image("assets/projection.svg"),
  caption: caption,
)

= 比较

#figure(
  grid(
    columns: 2,
    column-gutter: 1em,
    [#sub[原始] <sub-a>], [#sub[重复] <sub-b>],
  ),
  caption: [两个子图，各自编号 (a)(b)。],
) <fig-both>

@fig-both 中的 (@sub-a) 与 (@sub-b)：引用只给出字母，括号写在正文里。
