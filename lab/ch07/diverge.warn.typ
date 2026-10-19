// A state whose new value depends on its own final value never settles:
// every layout pass changes the input of the next one.
#let s = state("s", 0)
#context s.update(s.final() + 1)
#context s.get()
