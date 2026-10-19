// Font stacks. Libertinus, DejaVu and New Computer Modern ship inside the
// Typst binary; the Noto CJK families come from the flake (TYPST_FONT_PATHS).
// `latin-in-cjk` keeps Libertinus away from CJK punctuation such as “”, so
// those fall through to the full-width glyphs of Noto Serif CJK SC.
#let fonts = (
  serif: (
    (name: "Libertinus Serif", covers: "latin-in-cjk"),
    "Noto Serif CJK SC",
  ),
  sans: ("Noto Sans CJK SC",),
  mono: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"),
  math: ("New Computer Modern Math",),
)
