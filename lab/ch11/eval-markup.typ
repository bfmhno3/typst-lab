// eval turns a string into content (markup), a value (code) or math.
#let src = "*bold* and _emph_ with $x^2$"
#eval(src, mode: "markup")

// mode: "code" returns values, not content.
#assert.eq(eval("1 + 2 * 3", mode: "code"), 7)
#assert.eq(eval("(1, 2, 3).map(x => x * x)"), (1, 4, 9))

// mode: "math" parses math syntax.
#eval("a^2 + b^2 = c^2", mode: "math")

// Extra names go in `scope`.
#eval("[#who wrote this.]", mode: "code", scope: (who: "I"))
#eval("#who wrote this.", mode: "markup", scope: (who: "You"))
