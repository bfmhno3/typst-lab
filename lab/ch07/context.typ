#set page(width: 14cm, height: auto, margin: 1cm)

// Style values like `text.size` exist only inside `context`.
#set text(size: 14pt)
#let size-now = context text.size

// The result is content that is resolved when it is placed.
#assert.eq(type(size-now), content)
#text(size: 20pt)[在 20pt 里：#size-now]

// `here()` is the current location; `locate`-style queries read its page.
#context [第 #here().page() 页，位置 #here().position()。]

// `context` also gives access to `measure` and `layout`.
#context {
  let w = measure([中文abc]).width
  [这行文字宽 #calc.round(w.pt(), digits: 1) pt。]
}

#pagebreak()
#context [这是第 #here().page() 页。]
