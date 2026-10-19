// `&` marks the alignment point, `\` ends the line.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

$
  (a + b)^2 & = a^2 + 2 a b + b^2 \
            & = a^2 + b^2 + 2 a b
$

// Several columns: `&` alternates right- and left-aligned.
$
  x & = 1 & quad y & = 2 \
  z & = 3 & quad w & = 4
$

// An equation with a custom number, and without one.
#set math.equation(numbering: none)
$ f(x) = x^2 $
#math.equation(block: true, numbering: "(A)")[$ g(x) = x^3 $]
