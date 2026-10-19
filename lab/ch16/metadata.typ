// `document` sets the PDF metadata; the template fills it from `note`.
#set document(
  title: "元数据演示",
  author: ("bfmhno3", "Zhang San"),
  keywords: ("Typst", "PDF"),
  date: datetime(year: 2026, month: 10, day: 19),
)

= 元数据

用 `pdfinfo` 或 `exiftool` 查看这份 PDF 的标题、作者和关键词。
