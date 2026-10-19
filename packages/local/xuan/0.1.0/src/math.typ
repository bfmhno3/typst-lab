// Math operators and chapter-wise equation numbering.

#let rank = math.op("rank")
#let tr = math.op("tr")
#let diag = math.op("diag")
#let sgn = math.op("sgn")
#let argmin = math.op("argmin", limits: true)
#let argmax = math.op("argmax", limits: true)

/// "(<chapter>.<n>)" for the equation `el`, evaluated at its own location.
#let equation-number(el) = {
  let loc = el.location()
  numbering(
    "(1.1)",
    counter(heading).at(loc).first(),
    counter(math.equation).at(loc).first(),
  )
}

/// Show rules: number equations per chapter and make `@label` agree.
#let math-rules(body) = {
  set math.equation(numbering: n => context numbering(
    "(1.1)",
    counter(heading).get().first(),
    n,
  ))
  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    it
  }
  show ref: it => {
    let el = it.element
    if el != none and el.func() == math.equation {
      let supp = if it.supplement == auto { el.supplement } else {
        it.supplement
      }
      link(el.location(), [#supp~#equation-number(el)])
    } else { it }
  }
  body
}
