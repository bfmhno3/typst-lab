// Compiled with `--features bundle,html --format bundle` (see ../extra.sh).
#document("index.html", title: [首页])[
  = 首页
  #link(<blog>)[进入博客] 或下载 #link(<blog-pdf>)[PDF 版]。
]

#let post = [
  == 博客
  同一份内容同时输出为网页和 PDF。
]

#document("blog.html", title: [博客])[#post] <blog>

#document("blog.pdf", title: [博客])[#post] <blog-pdf>

#asset("hello.txt", bytes("hello from bundle"))
