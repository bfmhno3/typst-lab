# Chapter 16 extras: standards, HTML, bundle, eval, timings.
st=0
mkdir -p out/ch16

typst compile $TFLAGS --pdf-standard a-2b,ua-1 \
	lab/ch16/pdf-standards.typ out/ch16/pdf-standards-a2b-ua1.pdf \
	2>out/ch16/pdf-standards-a2b-ua1.stderr \
	&& echo "ok   pdf-standards a-2b,ua-1" || {
	echo "FAIL pdf-standards a-2b,ua-1"; cat out/ch16/pdf-standards-a2b-ua1.stderr; st=1; }

typst compile $TFLAGS --features html --format html \
	lab/ch16/html/site.typ out/ch16/site.html 2>out/ch16/html.stderr \
	&& echo "ok   html" || { echo "FAIL html"; cat out/ch16/html.stderr; st=1; }

rm -rf out/ch16/bundle
typst compile $TFLAGS --features bundle,html --format bundle \
	lab/ch16/bundle/site.typ out/ch16/bundle 2>out/ch16/bundle.stderr \
	&& echo "ok   bundle" || { echo "FAIL bundle"; cat out/ch16/bundle.stderr; st=1; }

typst eval $TFLAGS 'query(<item>).len()' --in lab/ch16/eval.typ \
	>out/ch16/eval-items.txt 2>out/ch16/eval.stderr \
	&& echo "ok   eval items = $(cat out/ch16/eval-items.txt)" \
	|| { echo "FAIL eval"; cat out/ch16/eval.stderr; st=1; }

if [ -f examples/homework/main.typ ]; then
	typst eval $TFLAGS 'query(<xuan-problem>).len()' --in examples/homework/main.typ \
		>out/ch16/eval.txt 2>>out/ch16/eval.stderr \
		&& echo "ok   eval problems = $(cat out/ch16/eval.txt)" \
		|| { echo "FAIL eval homework"; st=1; }
fi

if [ -f examples/notes/main.typ ]; then
	typst compile $TFLAGS --timings out/ch16/timings.json \
		examples/notes/main.typ out/ch16/notes-timed.pdf \
		&& echo "ok   timings ($(jq length out/ch16/timings.json) events)" \
		|| { echo "FAIL timings"; st=1; }
fi

typst compile $TFLAGS --deps out/ch16/deps.json \
	lab/ch12/modules/main.typ out/ch16/deps-demo.pdf \
	&& echo "ok   deps" || { echo "FAIL deps"; st=1; }

return $st
