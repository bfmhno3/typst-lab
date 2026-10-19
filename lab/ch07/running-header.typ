#set page(
  width: 12cm,
  height: 7cm,
  margin: (top: 2cm, rest: 1cm),
  header: context {
    // The header sees the document as of its own page.
    let here-page = here().page()
    let starts = query(heading.where(level: 1)).any(h => (
      h.location().page() == here-page
    ))
    if not starts {
      let before = query(heading.where(level: 1).before(here()))
      if before.len() > 0 { emph(before.last().body) }
    }
  },
)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => pagebreak(weak: true) + it

= 第一章
#lorem(80)

= 第二章
#lorem(120)
