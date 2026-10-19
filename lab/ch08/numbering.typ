// Equation numbers per chapter, labels, and supplements (set by xuan-base).
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

= 第一章
$ A x = b $ <eq-ls>
$ A^T A x = A^T b $ <eq-normal>

= 第二章
$ x^+ = (A^T A)^(-1) A^T b $ <eq-pinv>

由 @eq-ls 得 @eq-normal，再得 @eq-pinv。
第二章的编号从 1 重新开始，且引用显示的是公式所在的章，
而不是引用所在的章。

#ref(<eq-normal>, supplement: [式])
