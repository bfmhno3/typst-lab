# typst-lab

Companion code for the blog series "用 Xuan 从零学 Typst" (learning Typst from scratch by building the `xuan`
template package). Everything is built with Typst 0.15.1, using only built-in features except chapter 14, which pins
third-party packages from Typst Universe. The package `xuan` (宣纸) produces four kinds of documents: notes and reports,
homework with switchable solutions, slides, and a bilingual CV. Chapter 15 adds a Rust WebAssembly plugin that sorts a
glossary by pinyin.

The series is pinned to the tag `tutorial-v1`.

## Chapters

| Chapter | Topic | Post |
| --- | --- | --- |
| `ch01` | Markup syntax, `compile`, `watch`, Typst vs LaTeX timing | `/posts/typst-by-xuan-01-first-document/` |
| `ch02` | Code mode: values, types, control flow | `/posts/typst-by-xuan-02-code-mode/` |
| `ch03` | Functions, arguments, the content model | `/posts/typst-by-xuan-03-functions-and-content/` |
| `ch04` | `set` and `show` rules, selectors, the first `note` template | `/posts/typst-by-xuan-04-set-and-show/` |
| `ch05` | Fonts and Chinese typography | `/posts/typst-by-xuan-05-fonts-and-cjk/` |
| `ch06` | Page, boxes, grids, floats, transforms | `/posts/typst-by-xuan-06-page-and-layout/` |
| `ch07` | `context`, counters, state, `query`, theorems | `/posts/typst-by-xuan-07-context-counters-state/` |
| `ch08` | Math | `/posts/typst-by-xuan-08-math/` |
| `ch09` | Figures, tables, code, cross references, units | `/posts/typst-by-xuan-09-figures-tables-code/` |
| `ch10` | Bibliographies: BibTeX, Hayagriva, CSL, GB/T 7714 | `/posts/typst-by-xuan-10-bibliography/` |
| `ch11` | Data loading, `sys.inputs`, `eval`, the YAML-driven CV | `/posts/typst-by-xuan-11-data-driven-cv/` |
| `ch12` | Modules, `include`, the `path` type, the homework template | `/posts/typst-by-xuan-12-homework/` |
| `ch13` | Slides and drawing | `/posts/typst-by-xuan-13-slides-and-drawing/` |
| `ch14` | Typst Universe, CeTZ, Lilaq, Touying, local packages | `/posts/typst-by-xuan-14-packages-ecosystem/` |
| `ch15` | Rust WebAssembly plugin and the pinyin-sorted glossary | `/posts/typst-by-xuan-15-wasm-plugin/` |
| `ch16` | Export formats, PDF standards, tooling, tests, CI | `/posts/typst-by-xuan-16-export-and-tooling/` |

The posts live at <https://bfmhno3.github.io>.

## Layout

```text
packages/local/xuan/0.1.0/  the package: lib.typ, src/*.typ, template/, plugin/xuan_pinyin.wasm
lab/chNN/                   one directory of small lab files per chapter
examples/                   notes, homework, slides, cv, ecosystem: finished documents
plugin/                     Rust source of the WebAssembly plugin
tests/                      assert-based tests, one file per module
scripts/                    chapter runner and benchmark generator
```

Lab file conventions, enforced by `scripts/chapter.sh`:

- `*.fail.typ` must fail to compile; its error message is saved to `out/chNN/<name>.stderr`.
- `*.warn.typ` must compile with warnings; they are saved the same way.
- `fig-*.typ` is rendered to a PNG in `out/figures/`.
- Everything else is rendered to `out/chNN/<name>.pdf`. A subdirectory is compiled through its `main.typ`.
- `lab/chNN/extra.sh`, if present, runs afterwards for chapter-specific commands (CLI flags, other export formats).

## Running

Everything runs from the repository root inside the Nix dev shell (`nix develop`), which provides Typst 0.15.1,
typstyle, tinymist, Rust with the `wasm32-unknown-unknown` target, hyperfine, poppler and the Noto CJK fonts.
`TYPST_PACKAGE_PATH` points at `packages/`, so `@local/xuan:0.1.0` resolves without installing anything.

```bash
nix develop
make ch01      # one chapter
make all       # ch01 ... ch16, examples, tests
make ci        # formatting check plus all
make install   # symlink xuan into the user-level Typst package directory
make bench     # Typst vs xelatex timing (needs xelatex and latexmk outside the shell)
make plugin    # rebuild plugin/xuan_pinyin.wasm
make clean
```

`make ch14` downloads `@preview` packages on first use.

## License

Dual licensed under MIT or Apache-2.0, see `LICENSE-MIT` and `LICENSE-APACHE`.
