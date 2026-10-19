#import "fonts.typ": fonts

/// Typography defaults for Chinese (`lang: "zh"`) or English body text.
#let xuan-cjk(body, lang: "zh") = {
  let zh = lang == "zh"
  set text(
    font: fonts.serif,
    lang: lang,
    region: if zh { "cn" } else { none },
    cjk-latin-spacing: auto,
  )
  set par(
    justify: true,
    leading: 0.9em,
    spacing: 1.2em,
    first-line-indent: if zh { (amount: 2em, all: true) } else { 0pt },
  )
  show raw: set text(font: fonts.mono)
  show math.equation: set text(font: fonts.math)
  body
}
