#set page(width: 14cm, height: auto, margin: 1cm)
#set heading(numbering: "1.1")

// `query` returns every element that matches a selector, document-wide.
#outline(title: [自制目录], target: heading.where(level: 1))

= 简介
= 方法 <methods>
== 细节
= 结果

#context {
  let all = query(heading)
  [文档里有 #all.len() 个标题：#all.map(h => h.body).join("、")。]
  linebreak()
  let after = query(heading.where(level: 1).after(<methods>))
  [`<methods>` 之后有 #after.len() 个一级标题，最后一个在第
    #after.last().location().page() 页。]
}

// `metadata` carries arbitrary data to a query without printing anything.
#metadata((author: "bfmhno3")) <meta>
#context query(<meta>).first().value.author
