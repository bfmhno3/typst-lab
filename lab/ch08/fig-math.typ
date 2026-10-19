// A small gallery rendered as one PNG for the post.
#import "@local/xuan:0.1.0": *
#set page(width: auto, height: auto, margin: 12pt)
#show: xuan-base
#set text(size: 12pt)

$
  hat(x) = argmin_(x in RR^n) norm(A x - b)_2^2
  = (A^T A)^(-1) A^T b
$

$
  A = U Sigma V^T = sum_(i=1)^r sigma_i u_i v_i^T,
  quad sigma_1 >= sigma_2 >= dots.h.c >= sigma_r > 0
$

$ mat(1, 2; 3, 4) vec(x, y) = vec(x + 2 y, 3 x + 4 y) $
