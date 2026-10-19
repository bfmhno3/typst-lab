// Pass values from the shell: typst compile --input name=Typst inputs.typ
#let name = sys.inputs.at("name", default: "world")
// Inputs are always strings.
#assert.eq(type(name), str)

Hello, #name!

#if name == "Typst" [The flag was set.] else [Using the default.]
