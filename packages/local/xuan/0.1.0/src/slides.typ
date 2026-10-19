// Slides: one page per slide, steps as extra pages, progress bar footer.
#import "fonts.typ": fonts
#import "page.typ": title-block

/// Content shown from step `from` on; before that it is hidden, so the
/// layout does not jump. `hide` leaves list markers and enum numbers drawn,
/// so they are blanked inside the hidden copy.
#let uncover(k, from: 1, body) = {
  if k >= from { body } else {
    hide({
      set list(marker: [])
      set enum(numbering: _ => [])
      body
    })
  }
}

/// Content present only at the listed step(s).
#let only(k, at: (1,), body) = {
  let steps = if type(at) == array { at } else { (at,) }
  if k in steps { body }
}

/// A slide. `body` is content, or a function `k => content` that is called
/// once per step and produces `steps` pages sharing one slide number.
#let slide(title: none, steps: 1, body) = {
  let steps = if type(body) == function { steps } else { 1 }
  for k in range(1, steps + 1) {
    pagebreak(weak: true)
    if k == 1 { counter("xuan-slide").step() }
    if title != none {
      block(text(size: 1.4em, weight: "bold", title), below: 0.9em)
    }
    if type(body) == function { body(k) } else { body }
  }
}

/// Footer: progress bar over `n / N`.
#let slide-footer() = context {
  let n = counter("xuan-slide").get().first()
  let total = counter("xuan-slide").final().first()
  let accent = rgb("#1f4e9c")
  stack(
    spacing: 4pt,
    block(width: 100%, height: 2pt, fill: luma(225), rect(
      width: 100% * n / calc.max(total, 1),
      height: 2pt,
      fill: accent,
      stroke: none,
    )),
    align(right, text(size: 0.6em, fill: luma(110))[#n / #total]),
  )
}

/// The whole deck. Level-1 headings become section-divider slides.
#let slides(
  title: none,
  subtitle: none,
  author: (),
  date: auto,
  aspect: "16-9",
  lang: "zh",
  body,
) = {
  set document(title: if title == none { "" } else { title })
  set page(
    paper: "presentation-" + aspect,
    margin: (x: 2em, top: 2.5em, bottom: 2em),
    footer: slide-footer(),
  )
  set text(font: fonts.sans, size: 20pt, lang: lang)
  set par(leading: 0.7em, spacing: 1em)
  show raw: set text(font: fonts.mono, size: 0.85em)
  show math.equation: set text(font: fonts.math)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    counter("xuan-slide").step()
    v(1fr)
    align(center, text(
      size: 1.8em,
      weight: "bold",
      fill: rgb("#1f4e9c"),
      it.body,
    ))
    v(1fr)
  }
  page(footer: none, align(horizon, title-block(
    title: title,
    subtitle: subtitle,
    author: author,
    date: date,
    lang: lang,
  )))
  body
}
