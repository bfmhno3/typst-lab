// Font stacks. Libertinus, DejaVu and New Computer Modern ship inside the
// Typst binary; the Noto CJK families come from the flake (TYPST_FONT_PATHS).
#let fonts = (
  serif: ("Libertinus Serif", "Noto Serif CJK SC"),
  sans: ("Noto Sans CJK SC",),
  mono: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"),
  math: ("New Computer Modern Math",),
)
