// Glossary sorted by pinyin, using the Rust plugin in ../plugin.
#import "util.typ": pick

#let pinyin = plugin("../plugin/xuan_pinyin.wasm")

/// Sort keys for a list of strings, computed by the WebAssembly plugin.
#let pinyin-keys(words) = {
  str(pinyin.pinyin_keys(bytes(words.join("\n")))).split("\n")
}

/// Look up the entries registered by `glossary(...)` anywhere in the document.
#let entries-of(key) = {
  let found = query(<xuan-entries>)
  if found.len() == 0 {
    panic("xuan: term(" + repr(key) + ") needs a glossary(...) call")
  }
  let entries = found.first().value
  if key not in entries {
    panic("xuan: unknown glossary key: " + key)
  }
  entries
}

/// Print the term and record its use for the glossary.
#let term(key) = context {
  let entries = entries-of(key)
  [#entries.at(key).term#metadata(key)<xuan-term>]
}

/// List the terms used so far, ordered by pinyin.
#let glossary(entries, title: auto) = {
  [#metadata(entries) <xuan-entries>]
  context {
    let used = query(<xuan-term>).map(m => m.value).dedup()
    let words = used.map(k => entries.at(k).term)
    let keys = if words.len() == 0 { () } else { pinyin-keys(words) }
    let rows = used.zip(keys).sorted(key: pair => pair.at(1))
    let heading-text = pick(title, if text.lang == "zh" { "术语表" } else {
      "Glossary"
    })
    heading(heading-text)
    for (k, _) in rows {
      let e = entries.at(k)
      terms.item(strong(e.term), e.desc)
    }
  }
}
