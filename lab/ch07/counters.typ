#set page(width: 14cm, height: auto, margin: 1cm)
#set heading(numbering: "1.1")

// A counter is a named sequence of integer arrays.
#let notes = counter("note")
#let note(body) = {
  notes.step()
  block(stroke: (left: 2pt + blue), inset: (left: 6pt), [
    *注 #context notes.display()*：#body
  ])
}

= 第一节
#note[第一条]
#note[第二条]

= 第二节
// `update` sets the value; functions can compute the next one.
#notes.update(10)
#note[从 10 重新开始，变成 11]
#notes.update(n => n * 2)
#note[22 之后加一得 23]

// Built-in counters: `page` and `heading`.
#context [标题计数器现在是 #counter(heading).get()，页码 #counter(page).get()。]

// `at` reads a counter at a label; `final` reads it at the end of the document.
#context [
  笔记总数 #notes.final().first()。
  第一节结束时 heading 计数为 #counter(heading).at(<end-of-one>)。
]
#metadata(none) <end-of-one>

// 0.15: `display(at:)` formats the value at a given location.
#context counter(heading).display("1.1", at: <end-of-one>)
