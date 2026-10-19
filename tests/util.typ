#import "@local/xuan:0.1.0": *

#assert.eq(plain-text([*粗* 与 _斜_]), "粗 与 斜")
#assert.eq(plain-text([a #h(1em) b]), "a  b")
#assert.eq(plain-text("already a string"), "already a string")
#assert.eq(plain-text(none), "")

#assert.eq(ensure-array(1), (1,))
#assert.eq(ensure-array((1, 2)), (1, 2))

#assert.eq(pick(auto, 3), 3)
#assert.eq(pick(none, 3), 3)
#assert.eq(pick(0, 3), 0)
#assert.eq(pick(false, 3), false)

// `text(..., body)` and `box` wrap their content in other elements.
#assert.eq(plain-text(text(fill: red)[红 *色*]), "红 色")
#assert.eq(plain-text(box[a#super[2]]), "a2")
