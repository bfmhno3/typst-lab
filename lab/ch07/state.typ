#set page(width: 14cm, height: auto, margin: 1cm)

// State is a value that changes through the document, like a counter that can
// hold anything.
#let mode = state("mode", "正常")
当前模式：#context mode.get()

#mode.update("加粗")
#let tagged(body) = context {
  if mode.get() == "加粗" { strong(body) } else { body }
}
#tagged[在“加粗”模式下]

#mode.update("正常")
#tagged[回到正常模式]

// `at` and `final`.
#context [
  最终模式：#mode.final()。
  第 #here().page() 页开头的模式：#mode.at(<top>)。
]
#metadata(none) <top>

// A running maximum, updated with a function.
#let best = state("best", 0)
#for n in (3, 9, 4) { best.update(b => calc.max(b, n)) }
最大值：#context best.get()
