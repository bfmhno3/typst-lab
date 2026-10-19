#set page(width: 14cm, height: auto, margin: 1cm)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"))

// Transforms change appearance, not layout: the original box stays in place.
#let tag(body) = box(stroke: 0.5pt, inset: 4pt, body)

#tag[原样] #h(1cm)
#rotate(20deg, tag[旋转 20°]) #h(1cm)
#scale(x: 150%, y: 80%, tag[缩放]) #h(1cm)
#skew(ax: -15deg, tag[斜切]) #h(1cm)
#move(dx: 6pt, dy: -6pt, tag[平移])

// `rotate(reflow: true)` makes the layout follow the rotation.
#rotate(90deg, reflow: true, tag[reflow])
