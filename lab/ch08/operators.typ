// Built-in operators, `op`, and limits vs scripts placement.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

$ sin x + log n + lim_(n -> oo) a_n + max_i x_i $

// xuan adds rank, tr, diag, sgn; argmin/argmax put the subscript below.
$ rank(A) = tr(P), quad diag(1, 2, 3), quad sgn(x) $
$ hat(x) = argmin_(x in RR^n) norm(A x - b)^2 $

// op makes new operators; limits controls where scripts go.
#let Var = math.op("Var")
#let esssup = math.op("ess sup", limits: true)
$ Var(X) = EE[X^2] - EE[X]^2, quad esssup_(x in X) f(x) $

// scripts/limits force a placement for one expression.
$ scripts(sum)_(i=1)^n a_i quad limits(integral)_0^1 f $
$ integral_0^1 f(x) dif x quad sum_(i=1)^n quad product_(i=1)^n $
