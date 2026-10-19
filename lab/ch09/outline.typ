// outline: contents, and lists of figures and tables.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

#outline(title: [目录], depth: 2)
#outline(title: [图目录], target: figure.where(kind: image))
#outline(title: [表目录], target: figure.where(kind: table))

= 一
== 一点一
#figure(rect[图], caption: [第一张图])
= 二
#figure(table(columns: 1)[表], caption: [第一张表])
