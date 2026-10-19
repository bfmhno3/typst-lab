// figure: kinds, captions, labels, placement. Numbers are <chapter>.<n>.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

= 投影

#figure(
  image("assets/projection.svg", width: 60%),
  caption: [$b$ 在 $C(A)$ 上的投影。],
) <fig-proj>

@fig-proj 的残差与列空间正交。第二张图同章，编号递增：

#figure(
  rect(width: 3cm, height: 1cm, fill: luma(230))[占位],
  caption: [任意内容都可以放进 figure，kind 自动推断为 `image`。],
) <fig-rect>

= 下一章

#figure(
  image("assets/projection.svg", width: 40%),
  caption: [编号在新章重置。],
  placement: auto, // float to the top or bottom of the page
) <fig-again>

见 @fig-proj、@fig-rect 与 @fig-again。
