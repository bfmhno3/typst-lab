#set page(width: 14cm, height: auto, margin: 1cm)
#import "@local/xuan:0.1.0": plain-text

// Markup is sugar for element function calls.
#let c = [*粗体* 与 _斜体_]

#assert.eq(type(c), content)
#assert.eq(repr(c.func()), "sequence")
#assert(c.has("children"))
#assert.eq(repr(strong[a].func()), "strong")
#assert.eq(strong[a].body, [a])
#assert.eq(heading(level: 2)[x].level, 2)

// `fields()` lists every field, `at` reads one, `has` tests for it.
#let h = heading(level: 2, [标题])
#assert.eq(h.fields().level, 2)
#assert.eq(h.at("level"), 2)
#assert(h.has("body"))
#assert(not h.has("nothing"))

// What the compiler actually sees:
#raw(repr([*a* b]), block: true, lang: "text")
#raw(repr(c.children.map(x => x.func())), block: true, lang: "text")

// Flatten a tree back to a string.
#assert.eq(plain-text([*粗体* 与 _斜体_]), "粗体 与 斜体")
#assert.eq(plain-text[= 标题 *加粗*], "标题 加粗")
