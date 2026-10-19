#set page(width: 14cm, height: auto, margin: 1cm)
#set heading(numbering: "1.1")

= 标记语法速览 <tour>

普通段落，*加粗*，_强调_，行内代码 `let x = 1`，自动链接 https://typst.app。
空行分段；行末加反斜杠 \
可以强制换行。不换行空格 10~km，连字符 -- 与 --- 分别是 en dash 与 em dash。
智能引号："double" 与 'single'。

== 列表与术语

- 无序列表
- 第二项
  - 嵌套一层

+ 有序列表
+ 编号自动递增

/ 术语: 这是术语列表的说明。
/ Typst: 一门基于标记的排版语言。

== 代码块与标签 <code>

```rust
fn main() {
    println!("hello");
}
```

转义：\#、\*、\_，Unicode：\u{4e2d}\u{6587}。
引用：见 @tour 与 @code。

// 这一行是注释，不会出现在输出里。
/* 块注释
也一样。 */
