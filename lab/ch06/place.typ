#set page(width: 12cm, height: 8cm, margin: 1cm)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"))

// `place` takes its content out of the flow and positions it in the parent.
#place(top + right, dx: -4pt, dy: 4pt, text(fill: red)[角标])
#place(bottom + center, float: true, rect(fill: aqua, width: 100%)[
  `float: true` 的内容会被推到页面顶部或底部，正文绕开。
])

#lorem(70)

#place(
  top + center,
  scope: "parent",
  float: true,
  text(size: 8pt)[`scope: "parent"` 让浮动体跨过分栏。],
)
