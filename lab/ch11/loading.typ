// Every loader returns plain values; paths are relative to this file.
#let y = yaml("data/scores.yaml")
#assert.eq(y.students.first().name, "张三")

#let t = toml("data/cfg.toml")
#assert.eq(t.page.margin, 2.5)

#let j = json("data/obj.json")
#assert.eq(j.tags, ("typst", "json"))

// Default: array of arrays, header row included.
#let rows = csv("data/scores.csv")
#assert.eq(rows.first(), ("name", "score"))
// `row-type: dictionary` keys every row by the header.
#let recs = csv("data/scores.csv", row-type: dictionary)
#assert.eq(recs.at(1).score, "85")

// xml: an array of nodes; elements are dictionaries.
#let x = xml("data/scores.xml").first()
#assert.eq(x.tag, "course")
#assert.eq(x.attrs.code, "LA101")
#assert.eq(x.children.first().children, ("张三",))

#let c = cbor("data/a.cbor")
#assert.eq(c, (a: 1))

// read: text by default, bytes with encoding: none.
#assert.eq(read("data/hello.bin"), "hello")
#let b = read("data/hello.bin", encoding: none)
#assert.eq(type(b), bytes)
#assert.eq(b.len(), 5)
#assert.eq(array(b).first(), 104)
#assert.eq(str(b), "hello")

= Loaded data
- yaml: #y.course, #y.students.len() students
- csv: #recs.map(r => r.name + "=" + r.score).join(", ")
- xml code: #x.attrs.code
- bytes: #b.len() bytes, first byte #array(b).first()
