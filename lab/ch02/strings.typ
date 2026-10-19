#set page(width: 14cm, height: auto, margin: 1cm)

// A str is UTF-8: len() counts bytes, not characters.
#let s = "中文"
#assert.eq(s.len(), 6)
#assert.eq(s.clusters().len(), 2)
#assert.eq(s.codepoints().len(), 2)

// A decomposed é is one grapheme cluster but two codepoints and three bytes.
#let e = "e\u{0301}"
#assert.eq(e.len(), 3)
#assert.eq(e.codepoints().len(), 2)
#assert.eq(e.clusters().len(), 1)

// Slicing takes byte offsets and must land on a character boundary.
#assert.eq(s.slice(0, 3), "中")
#assert.eq(s.at(3), "文")

// Conversions and searching.
#assert.eq("中".to-unicode(), 20013)
#assert.eq(str.from-unicode(20013), "中")
#assert.eq("a,b,,c".split(","), ("a", "b", "", "c"))
#assert.eq("  trim me ".trim(), "trim me")
#assert.eq("Typst".replace(regex("[aeiou]"), "_"), "Typst")
#assert.eq("2026-10-19".find(regex("\d+")), "2026")
#assert.eq("ab" * 3, "ababab")
#assert.eq(upper("typst"), "TYPST")

#table(
  columns: 4,
  [*str*], [*bytes*], [*codepoints*], [*clusters*],
  ..(s, e, "abc")
    .map(x => (
      raw(repr(x)),
      str(x.len()),
      str(x.codepoints().len()),
      str(x.clusters().len()),
    ))
    .flatten(),
)
