// Code display: numbered block raw, subtle inline raw.

#let code-rules(body) = {
  show raw.where(block: false): it => box(
    fill: luma(240),
    inset: (x: 3pt),
    outset: (y: 3pt),
    radius: 2pt,
    it,
  )
  show raw.where(block: true): it => {
    show raw.line: line => box(width: 100%, grid(
      columns: (2em, 1fr),
      column-gutter: 0.8em,
      align(right, text(fill: luma(150), str(line.number))), line.body,
    ))
    set par(first-line-indent: 0pt, justify: false)
    block(
      width: 100%,
      fill: luma(245),
      inset: 8pt,
      radius: 4pt,
      breakable: true,
      it,
    )
  }
  body
}
