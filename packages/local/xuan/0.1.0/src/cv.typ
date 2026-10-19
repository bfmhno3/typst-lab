// One-page CV generated from a dictionary (see examples/cv/cv.yaml).
#import "cjk.typ": xuan-cjk
#import "fonts.typ": fonts

// Resolve a field: plain value, or (zh: ..., en: ...) by language.
#let tr(field, lang) = {
  if type(field) == dictionary and (lang in field) { field.at(lang) } else {
    field
  }
}

// Strings may carry markup, e.g. "*bold* and #link(...)".
#let rich(field, lang) = {
  let v = tr(field, lang)
  if type(v) == str { eval(v, mode: "markup") } else { v }
}

// "2023-09" -> datetime; "present" -> none.
#let parse-month(s) = {
  if s == "present" { return none }
  let (y, m) = s.split("-").map(int)
  datetime(year: y, month: m, day: 1)
}

#let fmt-month(s, lang) = {
  let d = parse-month(s)
  if d == none {
    if lang == "zh" { "至今" } else { "Present" }
  } else {
    d.display("[year].[month]")
  }
}

#let date-range(item, lang) = {
  fmt-month(item.start, lang) + "–" + fmt-month(item.end, lang)
}

#let section(title) = {
  v(0.6em)
  text(weight: "bold", size: 1.1em, title)
  v(-0.5em)
  line(length: 100%, stroke: 0.5pt)
  v(-0.2em)
}

// Left: title and role; right: dates.
#let entry(left, right, body: none) = {
  grid(
    columns: (1fr, auto),
    left, right,
  )
  if body != none { body }
}

#let bullets(items, lang) = {
  set par(first-line-indent: 0pt, justify: false)
  list(..items.map(b => rich(b, lang)))
}

#let cv(data, lang: "zh") = {
  assert(lang in ("zh", "en"), message: "xuan: cv lang must be zh or en")
  let t(field) = tr(field, lang)
  let zh = lang == "zh"
  set document(title: t(data.name) + " CV", author: t(data.name))
  set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm))
  show: xuan-cjk.with(lang: lang)
  set text(size: 10pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0.7em)
  set list(indent: 0.5em, spacing: 0.5em)

  align(center)[
    #text(size: 22pt, weight: "bold", font: fonts.sans, t(data.name))
    #v(-0.2em)
    #(
      link("mailto:" + data.email, data.email),
      data.phone,
      link("https://" + data.github, data.github),
      link("https://" + data.site, data.site),
    ).join(h(1em) + "|" + h(1em))
  ]

  section(if zh { "教育经历" } else { "Education" })
  for e in data.education {
    entry(
      [*#t(e.school)*, #t(e.degree)],
      date-range(e, lang),
      body: if "detail" in e { rich(e.detail, lang) },
    )
  }

  section(if zh { "实习经历" } else { "Experience" })
  for e in data.experience {
    entry(
      [*#t(e.org)*, #emph(t(e.role))],
      date-range(e, lang),
      body: bullets(e.bullets.map(t), lang),
    )
  }

  section(if zh { "项目经历" } else { "Projects" })
  for e in data.projects {
    entry(
      [*#t(e.name)*, #emph(t(e.role))],
      date-range(e, lang),
      body: bullets(e.bullets.map(t), lang),
    )
  }

  section(if zh { "技能" } else { "Skills" })
  for s in data.skills {
    [*#t(s.label)*#if zh [：] else [: ]#rich(s.items, lang) \ ]
  }
}
