// Codepoint order vs pinyin order for the same four terms.
#import "@local/xuan:0.1.0": *
#import "../../packages/local/xuan/0.1.0/src/glossary.typ": pinyin-keys
#set text(font: fonts.serif, lang: "zh")

#let words = ("卡尔曼", "奇异值", "矩阵", "最小二乘")
#let by-codepoint = words.sorted()
#let keys = pinyin-keys(words)
#let by-pinyin = words.zip(keys).sorted(key: p => p.at(1)).map(p => p.at(0))

#table(
  columns: 2,
  [codepoint], [pinyin],
  ..by-codepoint.zip(by-pinyin).flatten(),
)

#repr(by-codepoint) \
#repr(by-pinyin) \
#repr(keys)

#assert.eq(by-codepoint, ("卡尔曼", "奇异值", "最小二乘", "矩阵"))
#assert.eq(by-pinyin, ("矩阵", "卡尔曼", "奇异值", "最小二乘"))
