// raw: inline, block, lang tag, line numbers (xuan), tab size, from a file.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base

行内 `let x = 1` 与带语言的 #raw("fn main() {}", lang: "rust")。

// Block raw: xuan numbers every line through a `show raw.line` rule.
```rust
fn main() {
    println!("你好");
}
```

// `lang` selects the highlighter; `tab-size` sets the tab width.
#raw("a\tb", block: true, tab-size: 8, lang: "text")

// Pull code from a file, then show a few lines of it.
#let src = read("assets/projection.svg")
#raw(src.split("\n").slice(0, 3).join("\n"), block: true, lang: "xml")
