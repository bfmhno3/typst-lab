#import "cjk.typ": xuan-cjk
#import "code.typ": code-rules
#import "figure.typ": figure-rules
#import "math.typ": math-rules
#import "theorem.typ": theorem-rules

/// Document-wide defaults: CJK typography, heading numbering and spacing,
/// link colour, theorem, equation, figure and code rules.
#let xuan-base(body, lang: "zh", title: none) = {
  show: xuan-cjk.with(lang: lang)
  set heading(numbering: "1.1")
  show heading: set block(above: 1.4em, below: 0.9em)
  show heading.where(level: 1): set text(size: 1.4em)
  show heading.where(level: 1): set block(above: 1.8em, below: 1em)
  show link: set text(fill: rgb("#1f4e9c"))
  show: theorem-rules
  show: math-rules
  show: figure-rules
  show: code-rules
  body
}
