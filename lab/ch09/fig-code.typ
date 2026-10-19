#import "@local/xuan:0.1.0": *
#set page(width: auto, height: auto, margin: 12pt)
#show: xuan-base
#set par(first-line-indent: 0pt)

#block(width: 9cm)[
  ```typst
  #let f(x) = x * 2
  #for i in range(3) [
    第 #i 项：#f(i)
  ]
  ```
]
行内代码 `f(3)` 有浅灰底。
