// Lilaq: plot the CSV that examples/ecosystem ships.
#import "@preview/lilaq:0.6.0" as lq
#import "@local/xuan:0.1.0": fonts

#set page(width: auto, height: auto, margin: 12pt)
#set text(font: fonts.serif, size: 9pt)

#let rows = csv("/examples/ecosystem/data/damped.csv", row-type: dictionary)

#lq.diagram(
  width: 9cm,
  height: 4.5cm,
  xlabel: $t$,
  ylabel: $y$,
  lq.plot(
    rows.map(r => float(r.t)),
    rows.map(r => float(r.y)),
    mark: none,
    stroke: 1.2pt + rgb("#1f4e9c"),
  ),
)
