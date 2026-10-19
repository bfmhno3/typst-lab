// All import forms. Paths are relative to the importing file.
#import "a.typ" // module bound to `a`
#import "a.typ" as alpha // renamed
#import "a.typ": greet // one item
#import "a.typ": greet as hi, name as a-name // items with aliases
#import "/lab/ch12/modules/b.typ": both // root-relative (--root .)
#import "a.typ": * // everything public: `name`, `greet`, ...

#assert.eq(a.name, "a")
#assert.eq(alpha.name, "a")
#assert.eq(a-name, "a")
#assert.eq(name, "a")
#greet("you"); #hi("me") \
#both() \
// `include` pastes the other file's content, not its bindings.
#include "b.typ"
