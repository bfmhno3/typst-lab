# Compile inputs.typ twice: default, then with --input name=Typst.
typst compile $TFLAGS lab/ch11/inputs.typ out/ch11/inputs-default.pdf || return 1
typst compile $TFLAGS --input name=Typst lab/ch11/inputs.typ \
	out/ch11/inputs-typst.pdf || return 1
echo "ok   lab/ch11/inputs.typ (default and --input name=Typst)"
