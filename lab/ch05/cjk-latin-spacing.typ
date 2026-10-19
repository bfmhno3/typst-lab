#set page(width: 14cm, height: auto, margin: 1cm)
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), lang: "zh")

// Typst inserts a quarter-em gap between Chinese and Latin/digits by default.
#let sample = [中文Typst排版2026年]

#context {
  let width(spacing) = {
    measure(
      text(cjk-latin-spacing: spacing, size: 12pt, sample),
    ).width
  }
  let on = width(auto)
  let off = width(none)
  [
    - `auto`：#on.pt() pt
    - `none`：#off.pt() pt
    - 差值：#(on - off).pt() pt，共 #((on - off) / (0.25 * 12pt)) 处缝隙
  ]
}

#text(size: 12pt, cjk-latin-spacing: auto, sample) \
#text(size: 12pt, cjk-latin-spacing: none, sample)
