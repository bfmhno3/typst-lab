// Math mode: `$x$` is inline, `$ x $` (spaces inside) is a block equation.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

Inline: 级数 $sum_(k=1)^n k = n(n+1)/2$ 压在行内，
上下限变成角标；块公式则展开：

$ sum_(k=1)^n k = n(n+1)/2 $ <gauss>

Typst 的 `$ ... $` 两侧有空格即为块公式。公式 @gauss 带编号，
行内公式不带。用 `math.display` 与 `math.inline` 可以强制样式：
$display(sum_(k=1)^n k)$。

// Text in math needs quotes; multi-letter names are otherwise symbols.
$ "rank"(A) = dim "col"(A) $
