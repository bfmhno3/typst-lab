#set page(width: 14cm, height: auto, margin: 1cm)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"))

// `box` is inline, `block` is a paragraph-level container.
行内的 #box(fill: yellow, inset: 3pt, baseline: 20%)[box] 不会打断段落，
而 #block(fill: aqua, inset: 6pt, width: 100%)[block 独占一行，可以设宽度、
  圆角、描边、内边距和断页策略。]

#block(stroke: 0.5pt, radius: 4pt, inset: 8pt, breakable: false)[
  `breakable: false` 保证这个块不会被分页切开。
]

// Alignment, padding, spacing.
#align(right)[右对齐]
#align(center + horizon, rect(height: 1.5cm, width: 100%)[居中且垂直居中])
#pad(x: 1cm, rect(width: 100%)[`pad` 向内缩 1cm])
左 #h(1fr) 右（`1fr` 吃掉剩余空间）

#v(1em)
上面空了 `1em`，下面是 `stack`：
#stack(
  dir: ltr,
  spacing: 6pt,
  rect(width: 1cm),
  rect(width: 2cm),
  rect(width: 1cm),
)

// `repeat` fills a line; `hide` keeps the space but not the ink.
目录项 #box(width: 1fr, repeat[.]) 12
隐藏的 #hide[看不见] 仍占位
