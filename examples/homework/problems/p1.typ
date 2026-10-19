#import "@local/xuan:0.1.0": *

#problem(points: 25, title: "矩阵乘法")[
  设 $A = mat(1, 2; 3, 4)$，$B = mat(0, 1; 1, 0)$。计算 $A B$ 与 $B A$，
  并说明矩阵乘法是否可交换。
]
#solution[
  $ A B = mat(2, 1; 4, 3), quad B A = mat(3, 4; 1, 2). $
  两者不相等，所以一般不可交换。
]
