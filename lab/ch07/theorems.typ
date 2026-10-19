#import "@local/xuan:0.1.0": *

#show: note.with(title: "定理环境", author: "bfmhno3", date: datetime(
  year: 2026,
  month: 1,
  day: 1,
))

= 向量空间

#definition(
  title: "线性无关",
)[若 $sum c_i v_i = 0$ 蕴含所有 $c_i = 0$，则称 $v_i$ 线性无关。] <def-li>

#theorem(title: "秩–零化度")[$"rank"(A) + dim ker(A) = n$。] <thm-rn>

#proof[略。]

= 正交性

#lemma[正交向量线性无关。] <lem-orth>

见 @def-li、@thm-rn 与 @lem-orth。
