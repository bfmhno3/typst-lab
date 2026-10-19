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

// `tab-size` sets the tab width, and only takes effect as a set rule.
#[
  #set raw(tab-size: 8)
  #raw("x\ty", block: true, lang: "text")
]

// Pull code from a file, then show a few lines of it.
#let src = read("assets/projection.svg")
#raw(src.split("\n").slice(0, 3).join("\n"), block: true, lang: "xml")
