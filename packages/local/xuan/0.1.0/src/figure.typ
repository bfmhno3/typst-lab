// Figures and tables numbered "<chapter>.<n>", three-line tables.

#let figure-kinds = (image, table, raw)

/// "<chapter>.<n>" for the figure `el`, evaluated at its own location.
#let figure-number(el) = {
  let loc = el.location()
  numbering(
    "1.1",
    counter(heading).at(loc).first(),
    el.counter.at(loc).first(),
  )
}

#let figure-rules(body) = {
  show heading.where(level: 1): it => {
    for k in figure-kinds { counter(figure.where(kind: k)).update(0) }
    it
  }
  set figure(numbering: n => context numbering(
    "1.1",
    counter(heading).get().first(),
    n,
  ))
  show figure.where(kind: table): set figure.caption(position: top)

  // Three-line tables: no verticals, rules above, below the header, below.
  set table(stroke: (x, y) => (
    top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
  ))
  show table.cell.where(y: 0): strong
  // The closing 1pt rule is an hline after the last row.
  show table: it => {
    let f = it.fields()
    let cells = f.remove("children")
    let closed = cells.len() > 0 and cells.last().func() == table.hline
    if closed { it } else {
      table(..f, ..cells, table.hline(stroke: 1pt))
    }
  }

  // Outline entries evaluate `numbering` at the outline, not at the figure.
  show outline.entry: it => {
    let el = it.element
    if el.func() == figure and el.kind in figure-kinds {
      link(el.location(), it.indented(
        [#el.supplement~#figure-number(el)],
        it.inner(),
      ))
    } else { it }
  }

  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure and el.kind in figure-kinds {
      let supp = if it.supplement == auto { el.supplement } else {
        it.supplement
      }
      link(el.location(), [#supp~#figure-number(el)])
    } else { it }
  }
  body
}
