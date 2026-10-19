#set page(width: 14cm, height: auto, margin: 1cm)

// `..args` collects the extra positional and named arguments.
#let describe(..args) = {
  let pos = args.pos()
  let named = args.named()
  [位置参数 #pos.len() 个：#repr(pos)；命名参数 #named.len() 个：#repr(named)。]
}

#describe(1, "二", a: 3, b: 4) \
#describe()

// Spreading goes the other way: `..xs` expands an array or a dictionary.
#let rect-of(w, h, fill: none) = rect(width: w, height: h, fill: fill)
#let size = (2cm, 1cm)
#let style = (fill: aqua)
#rect-of(..size, ..style)

// 0.15: named values of `arguments` are available as fields.
#let args = arguments(1, 2, color: "red")
#assert.eq(args.color, "red")
#assert.eq(args.pos(), (1, 2))
#assert.eq(args.named(), (color: "red"))

// Forwarding: wrap a function and pass everything through.
#let loud(..args) = text(weight: "bold", ..args)
#loud(fill: red)[转发命名参数]
#assert.eq(calc.max(..(3, 9, 4)), 9)
