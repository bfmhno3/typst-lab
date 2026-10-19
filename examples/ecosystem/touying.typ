// Three slides of examples/slides, rebuilt with Touying.
#import "@preview/touying:0.8.0": *
#import themes.simple: *
#import "@local/xuan:0.1.0": fonts

#set text(font: fonts.sans, lang: "zh")
#show: simple-theme.with(aspect-ratio: "16-9")

= Typst 一小时入门

== 三种模式

- 标记模式：默认，写正文
- 代码模式：`#` 进入，写逻辑
- 数学模式：`$ ... $`，写公式

== 编译很快

编译一份 10 页文档：

#pause
- 解析：把标记变成语法树
#pause
- 求值：运行代码，得到 content
#pause
- 排版：多遍迭代，直到页码和引用稳定

== 一个公式

最小二乘的正规方程：
$ A^T A hat(x) = A^T b $
