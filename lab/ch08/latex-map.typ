// A LaTeX to Typst lookup table, rendered with the three-line style.
#import "@local/xuan:0.1.0": *
#set page(width: 14cm, height: auto, margin: 1cm)
#show: xuan-base
#set par(first-line-indent: 0pt)

#let map = (
  ("\\frac{a}{b}", "a/b", $a/b$),
  ("\\sqrt{x}", "sqrt(x)", $sqrt(x)$),
  ("\\sqrt[3]{x}", "root(3, x)", $root(3, x)$),
  ("x_i^2", "x_i^2", $x_i^2$),
  ("\\sum_{i=1}^n", "sum_(i=1)^n", $sum_(i=1)^n$),
  ("\\int_0^1 f\\,dx", "integral_0^1 f dif x", $integral_0^1 f dif x$),
  ("\\lim_{n\\to\\infty}", "lim_(n -> oo)", $lim_(n -> oo)$),
  ("\\alpha, \\beta", "alpha, beta", $alpha, beta$),
  ("\\leq, \\geq, \\neq", "lt.eq, gt.eq, eq.not", $lt.eq, gt.eq, eq.not$),
  ("\\to, \\Rightarrow", "->, =>", $->, =>$),
  ("\\mathbf{A}", "bold(A)", $bold(A)$),
  ("\\mathbb{R}", "RR or bb(R)", $RR$),
  ("\\mathcal{L}", "cal(L)", $cal(L)$),
  ("\\mathrm{d}x", "upright(d) x or dif x", $dif x$),
  ("\\hat{x}, \\bar{x}", "hat(x), macron(x)", $hat(x), macron(x)$),
  ("\\vec{v}", "arrow(v)", $arrow(v)$),
  ("\\dot{x}, \\ddot{x}", "dot(x), dot.double(x)", $dot(x), dot.double(x)$),
  ("\\left( x \\right)", "(x) or lr((x))", $lr((x))$),
  ("\\lvert x \\rvert", "abs(x)", $abs(x)$),
  ("\\lVert x \\rVert", "norm(x)", $norm(x)$),
  ("\\lfloor x \\rfloor", "floor(x)", $floor(x)$),
  ("\\begin{pmatrix}..\\end{pmatrix}", "mat(1, 2; 3, 4)", $mat(1, 2; 3, 4)$),
  (
    "\\begin{cases}..\\end{cases}",
    "cases(1 quad x > 0, 0 quad x <= 0)",
    $cases(1 quad x > 0, 0 quad x <= 0)$,
  ),
  ("a &= b \\\\ &= c", "a &= b \\ &= c", $a &= b \ &= c$),
  ("\\text{if}", "\"if\"", $"if"$),
  ("\\operatorname{rank}", "op(\"rank\") or rank", $rank$),
  ("\\underbrace{x}_{n}", "underbrace(x, n)", $underbrace(x, n)$),
  ("\\cancel{x}", "cancel(x)", $cancel(x)$),
  (
    "\\cdot, \\times, \\otimes",
    "dot, times, times.o",
    $dot, times, times.o$,
  ),
  ("\\ldots, \\cdots", "dots, dots.c", $dots, dots.c$),
  ("\\nabla, \\partial", "nabla, partial", $nabla, partial$),
  ("\\quad, \\,", "quad, thin", $a quad b thin c$),
)
#table(
  columns: (1fr, 1fr, auto),
  table.header[LaTeX][Typst][渲染],
  ..map.map(r => (raw(r.at(0)), raw(r.at(1)), r.at(2))).flatten(),
)
