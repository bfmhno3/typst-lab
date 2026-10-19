#import "@local/xuan:0.1.0": *
#set page(width: auto, height: auto, margin: 12pt)
#set text(font: fonts.serif, lang: "zh")

#let entries = (
  svd: (term: "奇异值分解", desc: [把矩阵写成 $U Sigma V^T$。]),
  lsq: (term: "最小二乘", desc: "使残差范数最小的拟合。"),
  mat: (term: "矩阵", desc: "按行列排列的数表。"),
  kalman: (term: "卡尔曼滤波", desc: "递推的线性最优估计。"),
)

#block(width: 9cm)[
  #term("lsq")、#term("svd")、#term("mat")、#term("kalman")

  #glossary(entries)
]
