#import "@local/xuan:0.1.0": *
#import "/packages/local/xuan/0.1.0/src/glossary.typ": pinyin-keys

// Codepoint order and pinyin order differ: 最 (U+6700) sorts before 矩 (U+77E9).
#let words = ("卡尔曼", "奇异值", "矩阵", "最小二乘")
#assert.eq(words.sorted(), ("卡尔曼", "奇异值", "最小二乘", "矩阵"))

#let keys = pinyin-keys(words)
#assert.eq(
  words.zip(keys).sorted(key: p => p.at(1)).map(p => p.at(0)),
  ("矩阵", "卡尔曼", "奇异值", "最小二乘"),
)

// Non-Han characters are lowercased and kept.
#assert.eq(pinyin-keys(("Abc矩阵",)), ("abcju zhen ",))

#let entries = (
  svd: (term: "奇异值分解", desc: "把矩阵分解为 $U Sigma V^T$。"),
  rank: (term: "秩", desc: "列空间的维数。"),
)
#term("svd") 与 #term("rank")

#glossary(entries)
