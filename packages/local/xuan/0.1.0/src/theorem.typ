// Numbered environments (theorem, lemma, ...) that share one counter,
// restart at every level-1 heading and can be referenced with `@label`.

#let theorem-kind = "xuan-theorem"

/// "<chapter>.<n>" for the environment figure `el`.
#let env-number(el) = {
  let loc = el.location()
  numbering(
    "1.1",
    counter(heading).at(loc).first(),
    el.counter.at(loc).first(),
  )
}

/// Build an environment function `(title: none, body)`.
#let make-env(kind-name, supplement-zh, supplement-en) = {
  (title: none, body) => figure(
    kind: theorem-kind,
    supplement: context {
      if text.lang == "zh" { supplement-zh } else { supplement-en }
    },
    caption: title,
    outlined: false,
    gap: 0pt,
    body,
  )
}

#let theorem = make-env("theorem", "定理", "Theorem")
#let lemma = make-env("lemma", "引理", "Lemma")
#let corollary = make-env("corollary", "推论", "Corollary")
#let definition = make-env("definition", "定义", "Definition")
#let example = make-env("example", "例", "Example")

/// Unnumbered proof ending with a right-aligned ∎.
#let proof(body) = {
  block(width: 100%, above: 0.8em, below: 0.8em, {
    set par(first-line-indent: 0pt)
    emph(context if text.lang == "zh" [证明.] else [Proof.])
    h(0.5em)
    body
    h(1fr)
    sym.qed
  })
}

/// Show rules for the environments; applied by `xuan-base`.
#let theorem-rules(body) = {
  show heading.where(level: 1): it => {
    counter(figure.where(kind: theorem-kind)).update(0)
    it
  }
  show figure.where(kind: theorem-kind): it => block(
    width: 100%,
    above: 0.8em,
    below: 0.8em,
    {
      set align(left)
      set par(first-line-indent: 0pt)
      strong[#it.supplement #env-number(it)]
      if it.caption != none [ (#it.caption.body)]
      [.]
      h(0.5em)
      emph(it.body)
    },
  )
  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure and el.kind == theorem-kind {
      let supp = if it.supplement == auto { el.supplement } else {
        it.supplement
      }
      link(el.location(), [#supp~#env-number(el)])
    } else { it }
  }
  body
}
