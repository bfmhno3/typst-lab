#set page(width: 14cm, height: auto, margin: 1cm)

// Named and default parameters; the last expression is the return value.
#let badge(text-fill: blue, size: 1em, body) = box(
  fill: text-fill.lighten(80%),
  inset: (x: 0.4em, y: 0.2em),
  radius: 3pt,
  text(fill: text-fill, size: size, body),
)

#badge[默认] #badge(text-fill: red)[红色] #badge(size: 1.4em)[大号]

// Functions are values: store them, pass them, return them.
#let twice(f) = x => f(f(x))
#assert.eq(twice(x => x + 3)(10), 16)

// `.with` fixes some arguments and returns a new function.
#let warn = badge.with(text-fill: orange)
#warn[警告]
#assert.eq(type(warn), function)

// Recursion works because `let` binds the name before the body runs.
#let fib(n) = if n < 2 { n } else { fib(n - 1) + fib(n - 2) }
#assert.eq(range(10).map(fib), (0, 1, 1, 2, 3, 5, 8, 13, 21, 34))

// Anonymous functions are closures over the scope where they were written.
#let make-adder(n) = x => x + n
#assert.eq(make-adder(5)(1), 6)
