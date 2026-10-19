// Compiled twice: plain, and with `--pdf-standard a-2b,ua-1` (see extra.sh).
#set document(title: "PDF/A 与 PDF/UA", author: "bfmhno3")
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), lang: "zh")

= 带标签的 PDF

标准要求字体全部嵌入、文档有标题和语言，PDF/UA 还要求图片有替代文字。

#figure(
  rect(width: 3cm, height: 1cm, fill: aqua),
  alt: "一个浅蓝色矩形",
  caption: [图片必须有 alt。],
)
