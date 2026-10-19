#import "base.typ": xuan-base
#import "header.typ": xuan-footer, xuan-header
#import "page.typ": title-block, xuan-page
#import "util.typ": ensure-array

/// Notes and reports.
#let note(
  title: none,
  subtitle: none,
  author: (),
  date: auto,
  abstract: none,
  keywords: (),
  toc: true,
  bibliography: none,
  paper: "a4",
  lang: "zh",
  body,
) = {
  set document(
    title: title,
    author: ensure-array(author),
    keywords: keywords,
  )
  show: xuan-page.with(paper: paper)
  set page(header: xuan-header(), footer: xuan-footer(lang: lang))
  show: xuan-base.with(lang: lang, title: title)
  title-block(
    title: title,
    subtitle: subtitle,
    author: author,
    date: date,
    lang: lang,
  )
  if abstract != none {
    align(center, block(width: 85%, align(left, {
      set par(first-line-indent: 0pt)
      strong(if lang == "zh" [摘要] else [Abstract])
      h(1em)
      abstract
    })))
  }
  if toc { outline(title: if lang == "zh" [目录] else [Contents]) }
  body
  if bibliography != none {
    show std.bibliography: set heading(numbering: none)
    bibliography
  }
}
