// Invalid UTF-8 makes the plugin return Err, which aborts compilation.
#let p = plugin("../../packages/local/xuan/0.1.0/plugin/xuan_pinyin.wasm")
#p.pinyin_keys(bytes((255, 254)))
