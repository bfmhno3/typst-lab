// Homework with switchable solutions and an auto-computed total.
#import "cjk.typ": xuan-cjk
#import "fonts.typ": fonts

#let solutions-on = state("xuan-solutions", true)

#let problem-counter = counter("xuan-problem-n")

/// `points` is stored in a metadata element so the header can sum it.
#let problem(points: none, title: none, body) = {
  problem-counter.step()
  [#metadata(points) <xuan-problem>]
  context {
    let n = problem-counter.get().first()
    let head = if text.lang == "zh" [第 #n 题] else [Problem #n]
    if title != none { head += [：#title] }
    if points != none {
      head += if text.lang == "zh" [（#points 分）] else [ (#points pts)]
    }
    v(0.8em)
    text(weight: "bold", head)
    parbreak()
    body
  }
}

/// Shown only when the `xuan-solutions` state is true.
#let solution(body) = context {
  if solutions-on.get() {
    let label = if text.lang == "zh" { "解答" } else { "Solution" }
    block(
      width: 100%,
      inset: (left: 0.8em, y: 0.4em),
      stroke: (left: 2pt + luma(150)),
      above: 0.8em,
    )[
      #text(weight: "bold", fill: luma(80), label) \
      #body
    ]
  }
}

#let homework(
  course: none,
  title: none,
  student: none,
  student-id: none,
  due: none,
  show-solutions: auto,
  lang: "zh",
  body,
) = {
  let zh = lang == "zh"
  let on = if show-solutions == auto {
    sys.inputs.at("solutions", default: "true") == "true"
  } else { show-solutions }
  set document(title: if title != none { title } else { "" })
  set page(paper: "a4", margin: 2.5cm)
  show: xuan-cjk.with(lang: lang)
  solutions-on.update(on)

  align(center)[
    #if course != none { text(size: 1.1em, course) }
    #v(-0.3em)
    #text(size: 1.7em, weight: "bold", title)
  ]
  let info = (
    if student != none { (if zh { "姓名" } else { "Name" }, student) },
    if student-id != none { (if zh { "学号" } else { "ID" }, student-id) },
    if due != none { (if zh { "截止日期" } else { "Due" }, due) },
  ).filter(x => x != none)
  grid(
    columns: info.len() + 1,
    column-gutter: 1.5em,
    ..info.map(((k, v)) => [#k#if zh [：] else [: ]#v]),
    context {
      let total = query(<xuan-problem>)
        .map(m => m.value)
        .filter(v => v != none)
        .sum(default: 0)
      if zh [总分：#total] else [Total: #total]
    },
  )
  line(length: 100%, stroke: 0.5pt)
  set par(first-line-indent: 0pt)
  set enum(numbering: "(a)")
  body
}
