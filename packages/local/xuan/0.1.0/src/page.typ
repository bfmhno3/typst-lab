/// Paper and margins.
#let xuan-page(body, paper: "a4", margin: 2.5cm) = {
  set page(paper: paper, margin: margin)
  body
}

/// Centered title, subtitle, authors and date.
#let title-block(
  title: none,
  subtitle: none,
  author: (),
  date: auto,
  lang: "zh",
) = {
  let authors = if type(author) == array { author } else { (author,) }
  let shown = if date == auto {
    let today = datetime.today()
    if lang == "zh" {
      today.display("[year] 年 [month padding:none] 月 [day padding:none] 日")
    } else {
      today.display("[month repr:long] [day padding:none], [year]")
    }
  } else if type(date) == datetime {
    date.display("[year]-[month]-[day]")
  } else {
    date
  }
  align(center, block(width: 100%, spacing: 2em)[
    #if title != none {
      block(text(size: 1.8em, weight: "bold", title), below: 0.6em)
    }
    #if subtitle != none {
      block(text(size: 1.2em, subtitle), below: 0.8em)
    }
    #if authors.len() > 0 {
      block(authors.join(h(1.5em)), below: 0.6em)
    }
    #if shown != none { shown }
  ])
}
