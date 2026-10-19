// Variants, decorations and code inside math.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

$
  bold(A) quad upright(d) quad cal(L) quad bb(R) quad frak(g) quad sans(T)
  quad mono(x) quad italic(x)
$
$
  cancel(x) / cancel(x) y, quad
  underbrace(1 + 2 + 3, "六") quad overbrace(a + b, "和")
$
$ x' quad x'' quad f'(x) quad x^((n)) quad x_i^2 quad sum_(i=1)^n x_i^2 $
$ root(3, x) quad sqrt(x^2 + y^2) quad frac(a, b) quad a slash b $
$ class("relation", ~) quad a class("binary", star) b $

// Code in math: `#` embeds, and loops produce math.
#let terms = range(1, 5).map(k => $x_#k$)
$ #terms.join($+$) = s $
$ #for k in range(1, 4) [$#k^2$ ] $
