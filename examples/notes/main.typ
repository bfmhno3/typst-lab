#import "@local/xuan:0.1.0": *

#show: note.with(
  title: "线性代数笔记：最小二乘与 SVD",
  subtitle: "从正规方程到伪逆",
  author: "bfmhno3",
  date: datetime(year: 2026, month: 10, day: 19),
  abstract: [
    这份笔记用一条线索串起两个主题：最小二乘问题的几何意义，以及奇异值分解
    如何给出它在任意矩阵上的统一解。所有公式按章编号，数据来自一个小实验。
  ],
  keywords: ("最小二乘", "SVD", "伪逆"),
  bibliography: bibliography("refs.bib", style: "gb-7714-2015-numeric"),
)

= 最小二乘

== 问题与几何

给定 $A in RR^(m times n)$ 与 $b in RR^m$，当 $m > n$ 时方程组 $A x = b$
通常无解。退而求其次，我们寻找使残差最小的 $x$：

$ hat(x) = argmin_(x in RR^n) norm(A x - b)_2^2. $ <eq-ls>

几何上，$A x$ 扫过 $A$ 的列空间 $C(A)$，所以 @eq-ls 的解对应 $b$ 在 $C(A)$ 上的正交投影
（见 @fig-proj），这一观点在 @strang2023 中有详细的图示。

#figure(
  image("figs/projection.svg", width: 55%),
  caption: [$b$ 在列空间上的投影，残差 $e$ 与 $C(A)$ 正交。],
) <fig-proj>

== 正规方程

#theorem(title: "正规方程")[
  若 $A$ 列满秩，则 @eq-ls 有唯一解，且满足
  $ A^T A hat(x) = A^T b. $ <eq-normal>
] <thm-normal>

#proof[
  令 $f(x) = norm(A x - b)^2$，则 $f(x) = x^T A^T A x - 2 x^T A^T b + b^T b$。
  梯度为 $2 A^T A x - 2 A^T b$，令其为零即得 @eq-normal。
  列满秩使 $A^T A$ 正定，所以驻点是唯一最小点。
]

由 @thm-normal 可以直接写出显式解，此时 $A^T A$ 可逆：

$ hat(x) = (A^T A)^(-1) A^T b, quad p = A hat(x). $ <eq-explicit>

#definition(title: "条件数")[
  矩阵 $A$ 的条件数为 $kappa(A) = sigma_1 slash sigma_r$，其中 $sigma_1$、$sigma_r$
  分别是最大与最小的非零奇异值。
] <def-cond>

直接求解 @eq-normal 会把条件数平方，$kappa(A^T A) = kappa(A)^2$，
因此数值上更常用 QR 或 SVD @golub2013。

== 一个小实验

我们用不同的方法拟合同一组 $m = #num(1000)$ 个测点，测量仪器的量程为
#qty-range(0, 50, "mm")，采样间隔 #qty(0.5, "ms")，重力加速度取
#qty(9.81, "m/s^2")。@tab-methods 汇总了三种解法的误差和耗时。

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, right, right),
    table.header[方法][残差范数][耗时],
    [正规方程], [#num("0.012345")], [#qty(4.1, "ms")],
    [QR 分解], [#num("0.012301")], [#qty(6.3, "ms")],
    [SVD], [#num("0.012301")], [#qty(19.4, "ms")],
  ),
  caption: [三种最小二乘解法的比较。],
) <tab-methods>

正规方程最快，但它的残差略大，原因正是 @def-cond 中提到的条件数平方。

= 奇异值分解

== 定义与性质

#theorem(title: "SVD")[
  任意 $A in RR^(m times n)$ 都可以分解为
  $ A = U Sigma V^T = sum_(i=1)^r sigma_i u_i v_i^T, $ <eq-svd>
  其中 $U$、$V$ 为正交矩阵，$Sigma = diag(sigma_1, dots, sigma_r)$ 的对角元
  $sigma_1 >= dots.h.c >= sigma_r > 0$，$r = rank(A)$。
]

#proof[
  对 $A^T A$ 做谱分解得到 $V$ 与 $sigma_i^2$，再令 $u_i = A v_i slash sigma_i$ 即可验证
  它们两两正交。细节见 @strang2023 与 @golub2013。
]

#example[
  取 $A = mat(3, 0; 0, 2)$，则 $U = V = I$，$Sigma = A$，条件数
  $kappa(A) = 3 slash 2$。
]

== 伪逆

#definition(title: "Moore–Penrose 伪逆")[
  若 $A = U Sigma V^T$，则 $A^+ = V Sigma^+ U^T$，其中 $Sigma^+$ 把非零
  奇异值取倒数后转置。
] <def-pinv>

对列满秩的 $A$，@def-pinv 给出的 $A^+ b$ 与 @eq-explicit 的结果一致：

$ A^+ b = V Sigma^+ U^T b = (A^T A)^(-1) A^T b. $ <eq-pinv>

而当 $A$ 秩亏时，@eq-pinv 的左端仍有定义，它给出所有最小二乘解中范数最小的
一个，这是 SVD 比正规方程多出来的能力。

#corollary[
  最小二乘问题的最小范数解是 $hat(x) = A^+ b$，其残差为
  $norm(b - A A^+ b)$。
]

用代码验证也很直接：

```python
import numpy as np
A = np.array([[1.0, 0.0], [1.0, 1.0], [1.0, 2.0]])
b = np.array([1.0, 2.0, 2.0])
x = np.linalg.pinv(A) @ b   # same as lstsq for full column rank
print(x)
```

行内代码如 `np.linalg.lstsq` 带有浅灰底。注意 @thm-normal、@eq-svd 与
@eq-pinv 分别位于不同章，章号随引用位置无关地显示正确。

= 小结与延伸

#term("lsq")问题的本质是#term("proj")，#term("svd") 把投影、#term("rank")与#term("cond")放进同一个分解。进一步阅读可参考
国内教材 @tongji2014 中关于正交化与二次型的章节。

#glossary(yaml("glossary.yaml"))
