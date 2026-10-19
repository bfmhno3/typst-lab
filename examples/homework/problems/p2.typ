#import "@local/xuan:0.1.0": *

#problem(points: 25, title: "行列式")[
  #enum(
    [求 $det mat(1, 2; 3, 4)$。],
    [若 $det A = 3$，求 $det(2 A)$（$A$ 为 $3 times 3$ 矩阵）。],
  )
]
#solution[
  #enum(
    [$1 dot 4 - 2 dot 3 = -2$。],
    [$det(2 A) = 2^3 det A = 24$。],
  )
]
