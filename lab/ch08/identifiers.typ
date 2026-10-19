// In math, single letters are variables; longer names look up symbols.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

- 单字母：$x y$ 是两个变量，$x y z$ 里空格只是分隔。
- 多字母：$alpha beta$ 是希腊字母，`$ab$` 查找名为 `ab` 的变量。
- 符号与修饰：$arrow.r$、$arrow.r.double$、$lt.eq$、$times$、$dots.h$。
- 引号里是文本：$"if" x > 0$；`#` 进入代码：$#(1 + 2) x$。
- 转义与 Unicode：$\{ x \}$、$\u{2211}$。

#let v = $bold(v)$
$ norm(v) = sqrt(v^T v) $
