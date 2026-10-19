// With fallback off, a missing character is drawn as a tofu box and Typst
// stays silent. Compare with the default.
#set text(font: "Libertinus Serif")
默认：Latin 与 汉字 \
#text(fallback: false)[关闭：Latin 与 汉字]
