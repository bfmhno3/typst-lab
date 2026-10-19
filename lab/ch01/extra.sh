# Chapter 1 extra: first-page renders of the four example documents.
# Needs `make examples` first (reads examples/*/main.typ, writes out/figures).
for x in notes homework slides cv; do
	if [ -f "examples/$x/main.typ" ]; then
		typst compile $TFLAGS --pages 1 --format png --ppi 72 \
			"examples/$x/main.typ" "out/figures/ch01-tour-$x.png" || return 1
	else
		echo "skip examples/$x (not present yet)"
	fi
done
