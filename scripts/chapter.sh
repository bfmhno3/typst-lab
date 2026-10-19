#!/usr/bin/env bash
# Compile every lab file of one chapter and check the expected outcome.
#   *.fail.typ   must fail; stderr is saved to out/<ch>/<name>.stderr
#   *.warn.typ   must succeed with non-empty stderr
#   fig-*.typ    rendered to out/figures/<ch>-<name>.png
#   others       rendered to out/<ch>/<name>.pdf
# A subdirectory is compiled via its main.typ / main.fail.typ / main.warn.typ.
# lab/<ch>/extra.sh, if present, is sourced afterwards (env: CH, TFLAGS).
set -u
ch="$1"
cd "$(dirname "$0")/.."
export CH="$ch"
export TFLAGS="--root . --ignore-system-fonts"
mkdir -p "out/$ch" out/figures
status=0

run_one() {
	local file="$1" name="$2" base
	base="$(basename "$file")"
	local err="out/$ch/$name.stderr"
	case "$base" in
	*.fail.typ)
		if typst compile $TFLAGS "$file" "out/$ch/$name.pdf" 2>"$err"; then
			echo "FAIL $file (expected a compile error)"
			status=1
		else
			echo "ok   $file (failed as expected)"
		fi
		;;
	*.warn.typ)
		if typst compile $TFLAGS "$file" "out/$ch/$name.pdf" 2>"$err" && [ -s "$err" ]; then
			echo "ok   $file (warned as expected)"
		else
			echo "FAIL $file (expected success with warnings)"
			status=1
		fi
		;;
	fig-*.typ)
		local fig="${name#fig-}"
		if typst compile $TFLAGS --format png --ppi 144 "$file" "out/figures/$ch-$fig.png" 2>"$err"; then
			echo "ok   $file"
		else
			echo "FAIL $file"
			cat "$err"
			status=1
		fi
		;;
	*)
		if typst compile $TFLAGS "$file" "out/$ch/$name.pdf" 2>"$err"; then
			echo "ok   $file"
		else
			echo "FAIL $file"
			cat "$err"
			status=1
		fi
		;;
	esac
}

for f in lab/"$ch"/*.typ; do
	[ -e "$f" ] || continue
	n="$(basename "$f" .typ)"
	n="${n%.fail}"
	n="${n%.warn}"
	run_one "$f" "$n"
done
for d in lab/"$ch"/*/; do
	[ -d "$d" ] || continue
	for m in main.typ main.fail.typ main.warn.typ; do
		if [ -e "$d$m" ]; then
			run_one "$d$m" "$(basename "$d")"
		fi
	done
done

if [ -f "lab/$ch/extra.sh" ]; then
	# shellcheck disable=SC1090
	. "lab/$ch/extra.sh" || status=1
fi
exit $status
