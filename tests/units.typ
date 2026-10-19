#import "@local/xuan:0.1.0": *

#let thin = "\u{2009}"

// Groups of three from the decimal point outwards, from 5 digits up.
#assert.eq(num("1234567.891"), "1" + thin + "234" + thin + "567.891")
#assert.eq(num("1234"), "1234")
#assert.eq(num("12345"), "12" + thin + "345")
#assert.eq(num("0.123456"), "0." + "123" + thin + "456")
#assert.eq(num(-1234567), "\u{2212}1" + thin + "234" + thin + "567")

// Quantities: upright unit, thin space after the number, `^n` superscripts.
#assert.eq(plain-text(qty(9.81, "m/s^2")), "9.81" + thin + "m/s2")
#assert.eq(
  plain-text(qty-range(0, 50, "mm", lang: "zh")),
  "0～50" + thin + "mm",
)
#assert.eq(plain-text(qty-range(0, 50, "mm", lang: "en")), "0–50" + thin + "mm")
