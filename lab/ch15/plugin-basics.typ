// Calling the plugin by hand: bytes in, bytes out.
#let p = plugin("../../packages/local/xuan/0.1.0/plugin/xuan_pinyin.wasm")

#let out = p.pinyin_keys(bytes("矩阵\nABC"))
#type(out), #out.len() bytes: #repr(str(out))

// Same input, same output: plugins are pure functions.
#assert.eq(out, p.pinyin_keys(bytes("矩阵\nABC")))

// Errors come back as Typst errors, which `assert` cannot catch,
// so we only show the valid path here. See bad-bytes.fail.typ.
