#set page(width: 14cm, height: auto, margin: 1cm)

// Every built-in value has a type; `type` returns it, `repr` shows the source.
#let samples = (
  none,
  auto,
  true,
  42,
  3.14,
  decimal("0.1"),
  "字",
  2.5cm,
  50%,
  1em + 3pt,
  1fr,
  90deg,
  version(0, 15, 1),
  <label>,
  regex("a+"),
  sym.arrow.r,
)

#table(
  columns: 2,
  [*repr*], [*type*],
  ..samples.map(v => (raw(repr(v)), raw(repr(type(v))))).flatten(),
)

#assert.eq(type(none), type(none))
#assert.eq(type(42), int)
#assert.eq(type(3.14), float)
#assert.eq(type(1em + 3pt), length)
#assert.eq(type(50% + 2pt), relative)

// Floats are binary, decimals are not.
#assert(0.1 + 0.2 != 0.3)
#assert.eq(decimal("0.1") + decimal("0.2"), decimal("0.3"))

// Integers are 64 bit; 0.15 added `int.min` and `int.max`.
#assert.eq(int.max, 9223372036854775807)
#assert.eq(int.min, -9223372036854775808)

// Units convert through methods.
#assert.eq(2.5cm.mm(), 25.0)
#assert.eq((1em + 3pt).em, 1.0)
#assert(calc.abs(90deg.rad() - calc.pi / 2) < 1e-12)

// Versions compare component-wise.
#assert(version(0, 15, 1) > version(0, 14))
#assert(sys.version >= version(0, 15, 1))
