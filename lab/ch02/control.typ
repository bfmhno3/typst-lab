#set page(width: 14cm, height: auto, margin: 1cm)

// `let` binds; a later `let` shadows, the old value is untouched.
#let x = 1
#let f() = x
#let x = 2
#assert.eq(f(), 1)
#assert.eq(x, 2)

// if / else is an expression.
#let sign(n) = if n > 0 { 1 } else if n < 0 { -1 } else { 0 }
#assert.eq((-5, 0, 7).map(sign), (-1, 0, 1))

// Code blocks join the values of their statements (strings with strings,
// content with content; mixing a string and an integer is an error).
#let joined = {
  "a"
  "b"
}
#assert.eq(joined, "ab")

// Loops; `break` and `continue` work in both.
#let collatz(n) = {
  let steps = 0
  while n != 1 {
    n = if calc.even(n) { calc.quo(n, 2) } else { 3 * n + 1 }
    steps += 1
  }
  steps
}
#assert.eq(collatz(27), 111)

#let odds = for i in range(1, 10) {
  if i > 7 { break }
  if calc.even(i) { continue }
  (i,)
}
#assert.eq(odds, (1, 3, 5, 7))

// Embedding code in markup: `#` takes the longest valid expression.
Collatz(27) = #collatz(27) 步，奇数 #odds.map(str).join("、")。
#("一" + "二")，#(1 + 2) 与 #1+2 不同：后者先输出 1。
