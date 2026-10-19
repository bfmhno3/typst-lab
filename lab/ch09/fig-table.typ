#import "@local/xuan:0.1.0": *
#set page(width: auto, height: auto, margin: 12pt)
#show: xuan-base
#set par(first-line-indent: 0pt)

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, right, right),
    table.header[方法][误差][耗时],
    [正规方程], [#num("0.0012")], [#qty(4.1, "ms")],
    [QR], [#num("0.0008")], [#qty(6.3, "ms")],
    [SVD], [#num("0.00079")], [#qty(19.4, "ms")],
  ),
  caption: [三线表与单位],
)
