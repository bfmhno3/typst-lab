// vec, mat, cases and delimiters.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

$
  A = mat(1, 2; 3, 4), quad
  x = vec(x_1, x_2, x_3), quad
  B = mat(delim: "[", 1, 0; 0, 1)
$

$ mat(1, dots.h, 0; dots.v, dots.down, dots.v; 0, dots.h, 1) $

$
  "sgn"(x) = cases(
    1 & "if" x > 0,
    0 & "if" x = 0,
    -1 & "otherwise",
  )
$

// lr scales delimiters; abs, norm, floor, ceil are shorthands.
$
  lr((sum_i a_i / b_i)) quad abs(x) quad norm(v) quad floor(x/2) quad ceil(x/2)
$
$ {x in RR | x > 0} = lr({x in RR mid(|) x > 0}) $
