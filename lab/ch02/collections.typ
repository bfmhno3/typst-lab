#set page(width: 14cm, height: auto, margin: 1cm)

// Arrays
#let xs = (3, 1, 2, 3, 1)
#assert.eq(xs.map(x => x * x), (9, 1, 4, 9, 1))
#assert.eq(xs.filter(x => x > 1), (3, 2, 3))
#assert.eq(xs.fold(0, (sum, x) => sum + x), 10)
#assert.eq(xs.dedup(), (3, 1, 2))
#assert.eq(xs.sorted(), (1, 1, 2, 3, 3))
#assert.eq(xs.sorted(key: x => -x), (3, 3, 2, 1, 1))
#assert.eq(("a", "b").enumerate(), ((0, "a"), (1, "b")))
#assert.eq(("a", "b").zip((1, 2)), (("a", 1), ("b", 2)))
#assert.eq(("a", "b", "c").join(", "), "a, b, c")
#assert.eq(range(1, 5, inclusive: true), (1, 2, 3, 4, 5))
#assert.eq(xs.at(10, default: none), none)

// Dictionaries keep insertion order.
#let d = (name: "Typst", year: 2023, stable: true)
#assert.eq(d.keys(), ("name", "year", "stable"))
#assert.eq(d.at("version", default: "?"), "?")

// 0.15: `map` and `filter` on a dictionary act on the values.
#assert.eq((a: 1, b: 2, c: 3).map(v => v * 2), (a: 2, b: 4, c: 6))
#assert.eq((a: 1, b: 2, c: 3).filter(v => v > 1), (b: 2, c: 3))

// Destructuring in `let` and in `for`.
#let (first, ..rest) = xs
#assert.eq(first, 3)
#assert.eq(rest, (1, 2, 3, 1))
#for (k, v) in d [#k: #repr(v) \ ]
#for (i, x) in xs.enumerate() [#i=#x #h(0.5em)]
