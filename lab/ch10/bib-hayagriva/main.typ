// Hayagriva YAML: same keys, same entries, different file format.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

= 最小二乘

正规方程的几何解释见 @strang2023，数值稳定性见 @golub2013[Ch.~5]。

// Style locale follows `text.lang` where the list is placed: an English
// list inside a Chinese document gets "and" and "6th ed." back.
// `full: true` lists every entry, cited or not.
#[
  #set text(lang: "en")
  #bibliography("../refs.yml", style: "ieee", full: true, title: [References])
]
