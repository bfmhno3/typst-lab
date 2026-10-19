# Sourced by scripts/chapter.sh (env: CH, TFLAGS). Must return nonzero on error.
out="out/$CH"
eco=examples/ecosystem

# 1. Touying deck, then the line-count comparison used in the post.
typst compile $TFLAGS "$eco/touying.typ" "$out/touying.pdf" || return 1
# The same three slides in examples/slides: preamble plus those slide blocks.
sub=$(awk '
	/^= /      { pre = 0 }
	NR == 1    { pre = 1 }
	pre        { n++ }
	/^#slide\(title: "(三种模式|编译很快|一个公式)"/ { inb = 1 }
	inb        { n++ }
	inb && /^\]\)?$/ { inb = 0 }
	END        { print n }' examples/slides/main.typ)
{
	echo "touying.typ        $(wc -l <"$eco/touying.typ") lines (3 slides)"
	echo "examples/slides    $sub lines (same 3 slides plus preamble)"
	echo "examples/slides    $(wc -l <examples/slides/main.typ) lines (whole deck)"
} >"$out/linecount.txt"
echo "ok   $eco/touying.typ -> $out/touying.pdf"

# 2. Install lab/ch14/manifest as @local/toy:0.1.0 in a scratch package path.
pkgs="$out/pkgs"
rm -rf "$pkgs"
mkdir -p "$pkgs/local/toy"
cp -r lab/ch14/manifest "$pkgs/local/toy/0.1.0"
rm "$pkgs/local/toy/0.1.0/main.typ"
cat >"$out/use-toy.typ" <<'TYP'
#import "@local/toy:0.1.0": greet
#greet("包")
TYP
typst compile $TFLAGS --package-path "$pkgs" "$out/use-toy.typ" \
	"$out/use-toy.pdf" || return 1
echo "ok   @local/toy:0.1.0 via --package-path $pkgs"

# 3. What the download left in the package cache.
cache="${XDG_CACHE_HOME:-$HOME/.cache}/typst/packages"
(cd "$cache" && ls -d preview/*/*) >"$out/cache.txt"
echo "ok   cache listing -> $out/cache.txt"
