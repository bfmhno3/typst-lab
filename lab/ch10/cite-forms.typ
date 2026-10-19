// cite forms: `@key`, supplements and `cite(form:)` under author-date style.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base
#set par(first-line-indent: 0pt)

普通引用 @strang2023；带页码 @golub2013[p.~12]。\
作者形式：#cite(<golub2013>, form: "author")；
年份形式：#cite(<golub2013>, form: "year")；
文中形式：#cite(<strang2023>, form: "prose")。\
隐藏引用只登记条目：#cite(<tongji2014>, form: none)。

#bibliography("refs.bib", style: "apa")
