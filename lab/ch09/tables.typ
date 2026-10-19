// table: header, cell spans, hline/vline, fill and align functions.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

= 数据

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, right, right),
    table.header[方法][误差][耗时],
    [正规方程], [1.2e-3], [4.1 ms],
    [QR], [8.0e-4], [6.3 ms],
    [SVD], [7.9e-4], [19.4 ms],
  ),
  caption: [三种最小二乘解法。表题在上，三线表由 xuan 提供。],
) <tab-methods>

// Everything below is plain `table`: spans, extra rules, fills.
#table(
  columns: 4,
  align: center,
  fill: (x, y) => if y > 0 and calc.odd(y) { luma(245) },
  table.header(table.cell(colspan: 4)[合并表头]),
  table.hline(stroke: 0.5pt),
  [a], [b], [c], [d],
  table.cell(rowspan: 2)[跨行], [1], [2], [3],
  [4], [5], [6],
  table.footer[页脚][-][-][-],
)

见 @tab-methods。
