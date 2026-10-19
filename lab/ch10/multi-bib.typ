// 0.15: several bibliographies. `target` picks which citations a list
// shows; `group` decides whether numbering continues across lists.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base
#show bibliography: set heading(offset: 1)

// A local list: cites inside `body` go here and nowhere else.
#let local-bib(body, group: auto) = context {
  body
  bibliography(
    "refs.bib",
    style: "ieee",
    title: none,
    target: selector(cite).within(here()),
    group: group,
  )
}

= 正文
正文引用 @tongji2014。

#block(stroke: (left: 1.5pt + blue), inset: 0.8em)[
  #local-bib[英文教材 @strang2023 与 @golub2013。]
]

#block(stroke: (left: 1.5pt + red), inset: 0.8em)[
  // group: none restarts at [1]; with `auto` it would continue at [3].
  #local-bib(group: none)[再引一次 @golub2013。]
]

#bibliography("refs.bib", style: "ieee", title: [总参考文献])
