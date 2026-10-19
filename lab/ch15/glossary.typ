// term() marks a use; glossary() lists the used terms in pinyin order.
#import "@local/xuan:0.1.0": *
#set text(font: fonts.serif, lang: "zh")

#let entries = (
  svd: (term: "奇异值分解", desc: [把矩阵写成 $U Sigma V^T$。]),
  lsq: (term: "最小二乘", desc: "使残差范数最小的拟合。"),
  rank: (term: "秩", desc: "列空间的维数。"),
  kalman: (term: "卡尔曼滤波", desc: "递推的线性最优估计。"),
  unused: (term: "伪逆", desc: "这一条没有被引用，不会出现。"),
)

正文先提到 #term("lsq")，再提到 #term("svd") 和 #term("rank")，
最后又提到 #term("lsq")，去重后只列一次。

#glossary(entries)
