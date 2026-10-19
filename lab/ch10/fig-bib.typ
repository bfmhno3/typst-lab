// One source, four styles: each block owns a local bibliography.
#import "@local/xuan:0.1.0": *
#set page(width: auto, height: auto, margin: 12pt)
#show: xuan-base
#set par(first-line-indent: 0pt)
#set text(size: 9pt)

#let sample(style) = block(width: 11cm, context {
  strong(raw(style))
  [: ] + cite(<golub2013>)
  bibliography(
    "refs.bib",
    style: style,
    title: none,
    target: selector(cite).within(here()),
    group: none,
  )
  v(0.8em)
})

#sample("gb-7714-2015-numeric")
#sample("ieee")
#sample("apa")
#sample("chicago-author-date")
