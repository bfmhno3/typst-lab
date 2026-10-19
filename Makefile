# typst-lab: run everything from the repo root inside `nix develop`.
ifndef TYPST_FONT_PATHS
$(error run inside nix develop)
endif

CHAPTERS := ch01 ch02 ch03 ch04 ch05 ch06 ch07 ch08 ch09 ch10 ch11 ch12 ch13 ch14 ch15 ch16
TFLAGS := --root . --ignore-system-fonts
EXAMPLES := $(patsubst examples/%/main.typ,%,$(wildcard examples/*/main.typ))

.PHONY: all examples figures test fmt fmt-check plugin install bench ci clean $(CHAPTERS)

all: examples $(CHAPTERS) test

# Chapters 1 and 16 read the finished examples in their extras.
ch01 ch16: examples

# Chapter extras live in lab/<chNN>/extra.sh and are sourced by scripts/chapter.sh.
$(CHAPTERS): %:
	./scripts/chapter.sh $*

examples:
	@mkdir -p out/examples
	@for d in $(EXAMPLES); do \
		echo "typst compile examples/$$d/main.typ"; \
		typst compile $(TFLAGS) examples/$$d/main.typ out/examples/$$d.pdf || exit 1; \
	done
	@if [ -f examples/cv/main.typ ]; then typst compile $(TFLAGS) --input lang=en examples/cv/main.typ out/examples/cv-en.pdf || exit 1; fi
	@if [ -f examples/homework/main.typ ]; then typst compile $(TFLAGS) --input solutions=false examples/homework/main.typ out/examples/homework-questions.pdf || exit 1; fi

figures: $(CHAPTERS)

test:
	@mkdir -p out/tests
	@for f in tests/*.typ; do \
		echo "typst compile $$f"; \
		typst compile $(TFLAGS) $$f out/tests/$$(basename $$f .typ).pdf || exit 1; \
	done

TYP_FILES = $(shell find . -name '*.typ' -not -path './plugin/*' -not -path './out/*' -not -path './.direnv/*' -not -name '*.fail.typ')

fmt:
	typstyle -i -l 80 $(TYP_FILES)

fmt-check:
	typstyle --check -l 80 $(TYP_FILES)

plugin:
	cd plugin && cargo build --release --target wasm32-unknown-unknown && cp target/wasm32-unknown-unknown/release/xuan_pinyin.wasm ../packages/local/xuan/0.1.0/plugin/

install:
	mkdir -p ~/.local/share/typst/packages/local && ln -sfn "$(CURDIR)/packages/local/xuan" ~/.local/share/typst/packages/local/xuan

# Not part of `all` or `ci`: needs xelatex outside the shell.
bench:
	@mkdir -p out/bench
	@if command -v xelatex >/dev/null 2>&1 && command -v latexmk >/dev/null 2>&1; then \
		hyperfine --warmup 2 \
			--prepare 'true' \
			--prepare 'latexmk -C -outdir=out/bench/tex lab/ch01/bench/same.tex >/dev/null 2>&1; true' \
			'typst compile --root . lab/ch01/bench/same.typ out/bench/same.pdf' \
			'latexmk -xelatex -interaction=nonstopmode -outdir=out/bench/tex lab/ch01/bench/same.tex >/dev/null'; \
	else \
		echo "skip: xelatex not found"; \
		hyperfine --warmup 2 'typst compile --root . lab/ch01/bench/same.typ out/bench/same.pdf'; \
	fi

ci: fmt-check all

clean:
	rm -rf out
