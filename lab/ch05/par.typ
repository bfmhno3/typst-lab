#set page(width: 12cm, height: auto, margin: 1cm)
#set text(
  font: ("Libertinus Serif", "Noto Serif CJK SC"),
  lang: "zh",
  size: 11pt,
)

// Chinese convention: indent every paragraph by two characters.
// `all: true` also indents the first paragraph after a heading.
#set par(
  justify: true,
  leading: 0.9em,
  spacing: 1.2em,
  first-line-indent: (amount: 2em, all: true),
)
#set heading(numbering: "1.")

= 缩进

排版中文时，每段首行缩进两个汉字宽，行距比西文略大。段落之间不需要额外空行，但这里用 `spacing` 留了一点。

// 0.15: first-line-indent folds, so a later rule can change one key.
#set par(first-line-indent: (amount: 0pt))
这一段把 amount 改成了 0，`all` 仍然继承自上面的规则。

// Hanging indent for references.
#set par(first-line-indent: 0pt, hanging-indent: 2em)
[1] Knuth, D. E. _The TeXbook_. Addison-Wesley, 1984. 这条参考文献的第二行会整体悬挂缩进。

// Line breaking: optimized (default) vs simple.
#set par(hanging-indent: 0pt, linebreaks: "simple")
简单断行直接贪心填满每一行，不做全段落优化，所以右边缘的空白更不均匀一些。
