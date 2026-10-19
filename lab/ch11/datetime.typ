// datetime and duration: construction, display, arithmetic.
#let d = datetime(year: 2026, month: 11, day: 2)
#assert.eq(d.weekday(), 1) // Monday
#assert.eq(d.ordinal(), 306)
#assert.eq(d.display("[year]-[month]-[day]"), "2026-11-02")

// Dates subtract into durations; durations add back.
#let span = datetime(year: 2026, month: 12, day: 25) - d
#assert.eq(span.days(), 53)
#assert.eq((d + duration(days: 30)).month(), 12)

// Time-only values and offsets in display strings.
#let t = datetime(hour: 9, minute: 5, second: 0)
#assert.eq(t.display("[hour]:[minute]"), "09:05")

// datetime.today() changes daily: never assert on it.
= Dates
- due: #d.display("[year] 年 [month padding:none] 月 [day padding:none] 日")
- days until Christmas: #span.days()
- today has year >= 2026: #(datetime.today().year() >= 2026)
