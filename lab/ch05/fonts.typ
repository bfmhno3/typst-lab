#set page(width: 14cm, height: auto, margin: 1cm)

// A font list is a fallback chain: Typst picks the first family covering
// each character. Latin falls to Libertinus, Chinese to Noto Serif CJK SC.
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), size: 12pt)

Fallback：Typst 排版 abc 123。

// `covers` restricts a family to a set of characters.
#let latin-only = (
  name: "Noto Serif CJK SC",
  covers: regex("[\u{4e00}-\u{9fff}]"),
)
#text(font: (
  latin-only,
  "Libertinus Serif",
))[Han 走 Noto，English 走 Libertinus。]

// Weight, style, tracking, spacing.
#text(weight: "bold")[粗体 bold] #text(style: "italic")[italic 斜体]
#text(tracking: 2pt)[字距 tracking] #text(spacing: 200%)[词距 word spacing]

// 0.15: variable fonts expose axes through `variations`.
#text(weight: 300)[Light 300 轻] \
#text(weight: 900)[Black 900 黑] \
#text(variations: (wght: 600))[wght=600 手动指定]

// OpenType features and number styles.
#text(features: ("smcp",))[Small caps via feature] \
#text(number-type: "old-style")[0123456789] vs
#text(number-type: "lining")[0123456789]
#smallcaps[smallcaps] #upper[upper] #lower[LOWER]
