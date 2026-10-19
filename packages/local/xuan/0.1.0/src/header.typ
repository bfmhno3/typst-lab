/// Running header: current chapter on the left, document title on the right.
/// Suppressed on pages that start a level-1 heading.
#let xuan-header() = context {
  let starts = query(heading.where(level: 1)).any(h => (
    h.location().page() == here().page()
  ))
  if not starts {
    let before = query(heading.where(level: 1).before(here()))
    let chapter = if before.len() > 0 { before.last().body } else { none }
    let title = document.title
    set text(size: 0.85em)
    grid(
      columns: (1fr, 1fr),
      align(left, chapter),
      align(right, title),
    )
    v(-0.5em)
    line(length: 100%, stroke: 0.4pt)
  }
}

/// Footer: `第 x 页 / 共 y 页` (zh) or `x / y` (en).
#let xuan-footer(lang: "zh") = context {
  let x = counter(page).get().first()
  let y = counter(page).final().first()
  set text(size: 0.85em)
  align(center, if lang == "zh" [第 #x 页 / 共 #y 页] else [#x / #y])
}
