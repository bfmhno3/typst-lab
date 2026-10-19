#import "@local/xuan:0.1.0": *

#set page(width: 11cm, height: auto, margin: 12pt)
#show: xuan-base

= 向量空间

#definition(title: "线性无关")[
  若 $sum c_i v_i = 0$ 蕴含所有 $c_i = 0$，则称 $v_i$ 线性无关。
] <def-li>

#theorem(title: "秩零化度")[$"rank"(A) + dim ker(A) = n$。] <thm-rn>

#proof[由 @def-li 与基扩张即得。]

= 正交性
#lemma[正交向量线性无关，参见 @thm-rn。]
