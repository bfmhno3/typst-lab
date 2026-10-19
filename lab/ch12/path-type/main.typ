// 0.15: path("...") is resolved against THIS file, wherever it is used.
#import "lib/helper.typ": first-row

// Resolves relative to main.typ: data/scores.csv here (caller).
#let from-path = first-row(path("data/scores.csv"))
// A plain string resolves where it is read: lib/data/scores.csv (helper).
#let from-str = first-row("data/scores.csv")

#assert.eq(from-path.first(), "caller")
#assert.eq(from-str.first(), "helper")

- `path("data/scores.csv")` loaded the #from-path.first() file
- `"data/scores.csv"` loaded the #from-str.first() file
