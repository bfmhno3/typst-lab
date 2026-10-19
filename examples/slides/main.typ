#import "@local/xuan:0.1.0": *

#show: slides.with(
  title: "Typst 一小时入门",
  subtitle: "标记、脚本与排版",
  author: "张三",
  date: "2026 年 10 月",
)

= 为什么是 Typst

#slide(title: "三种模式")[
  - 标记模式：默认，写正文
  - 代码模式：`#` 进入，写逻辑
  - 数学模式：`$ ... $`，写公式

  整个文档是一棵函数调用树，`set` 与 `show` 改变它的样式。
]

#slide(title: "编译很快", steps: 3, k => [
  编译一份 10 页文档：
  #v(0.5em)
  #uncover(k, from: 1)[- 解析：把标记变成语法树]
  #uncover(k, from: 2)[- 求值：运行代码，得到 content]
  #uncover(k, from: 3)[- 排版：多遍迭代，直到页码和引用稳定]
])

= 数学与数据

#slide(title: "一个公式")[
  最小二乘的正规方程：
  $ A^T A hat(x) = A^T b $
  当 $A$ 列满秩时，解唯一：$hat(x) = (A^T A)^(-1) A^T b$。
]

#slide(title: "一张表")[
  #align(center, table(
    columns: 3,
    align: (left, right, right),
    stroke: (x, y) => if y == 0 { (bottom: 0.8pt) },
    table.header[*工具*][*冷启动*][*增量*],
    [Typst], [0.3 s], [20 ms],
    [XeLaTeX], [3 s], [2 s],
  ))
]

#slide(title: "一段代码")[
  ```typ
  #let double(x) = x * 2
  #for i in range(1, 4) [
    - #i 的两倍是 #double(i)
  ]
  ```
]

= 绘图

#slide(title: "内置图形", steps: 2, k => [
  #align(center, box(width: 12em, height: 6em, {
    place(rect(width: 5em, height: 4em, fill: rgb("#cfe0f5"), radius: 4pt))
    place(dx: 6.5em, circle(radius: 2em, fill: rgb("#f5d9cf")))
    only(k, at: 2, place(dx: 4.8em, dy: 2em, line(
      length: 2em,
      stroke: 2pt + rgb("#1f4e9c"),
    )))
  }))
  #uncover(k, from: 2)[矩形与圆之间多了一条线。]
])

#slide(title: "渐变与描边")[
  #grid(
    columns: 2,
    gutter: 1em,
    rect(
      width: 100%,
      height: 4em,
      fill: gradient.linear(rgb("#1f4e9c"), rgb("#e7a33e")),
    ),
    rect(
      width: 100%,
      height: 4em,
      fill: none,
      stroke: (paint: rgb("#1f4e9c"), thickness: 2pt, dash: "dashed"),
    ),
  )
]

= 小结

#slide(title: "带走什么")[
  - 一切都是函数调用
  - `set` 改默认值，`show` 改渲染
  - `context` 让文档读到自己的布局
  - 包与插件扩展生态
]

#slide(title: "谢谢")[
  问题与讨论
]
