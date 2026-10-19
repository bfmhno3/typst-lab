#set page(width: 14cm, height: auto, margin: 1cm)
#set heading(numbering: "1.")

// where: filter by field.
#show heading.where(level: 2): set text(fill: blue)
// label: only the element carrying <special>.
#show <special>: set text(fill: red)
// or: either selector.
#show selector(strong).or(emph): set text(fill: purple)

= 一级标题
== 二级标题
#[这是 *粗体* 与 _斜体_。] <special>
#metadata(none) <mark>

= 标记之后的一级标题
== 标题里的 _斜体_

// `before`, `after` and 0.15 `within` cannot drive a show rule, but they work
// in `query`.
#context [
  标记之后有 #query(heading.where(level: 1).after(<mark>)).len() 个一级标题，
  之前有 #query(heading.where(level: 1).before(<mark>)).len() 个。
]
#context [
  标题里的斜体有 #query(selector(emph).within(heading)).len() 处，
  全文共 #query(emph).len() 处。
]
