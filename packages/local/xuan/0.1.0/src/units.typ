// Numbers and quantities: `num`, `qty`, `qty-range`.

#let thin = "\u{2009}"

/// Group a run of digits by thin spaces. From the right for integers,
/// from the left for fractions; runs shorter than 5 digits stay intact.
#let group(digits, from-right: true) = {
  let cs = digits.clusters()
  if cs.len() < 5 { return digits }
  let out = ()
  let n = cs.len()
  for (i, c) in cs.enumerate() {
    let boundary = if from-right { calc.rem(n - i, 3) == 0 } else {
      calc.rem(i, 3) == 0
    }
    if i > 0 and boundary { out.push(thin) }
    out.push(c)
  }
  out.join()
}

/// Digits grouped by thin spaces, minus rendered as U+2212.
#let num(value) = {
  let s = str(value).replace("-", "\u{2212}")
  let sign = ""
  if s.starts-with("\u{2212}") {
    sign = "\u{2212}"
    s = s.slice(3)
  }
  let parts = s.split(".")
  let whole = group(parts.at(0))
  let frac = if parts.len() > 1 {
    "." + group(parts.at(1), from-right: false)
  } else { "" }
  sign + whole + frac
}

/// Render a unit string such as "m/s^2" or "kg m^-1" upright.
#let unit(spec) = {
  let pat = regex("(\s+|/)|([^\s/^]+)(?:\^([-+]?\d+))?")
  let parts = ()
  for m in spec.matches(pat) {
    let sep = m.captures.at(0)
    if sep != none {
      parts.push(if sep == "/" { "/" } else { thin })
    } else {
      parts.push(m.captures.at(1))
      let p = m.captures.at(2)
      if p != none { parts.push(super(p.replace("-", "\u{2212}"))) }
    }
  }
  text(style: "normal", parts.join())
}

/// Number plus unit, kept on one line.
#let qty(value, spec) = box(num(value) + thin + unit(spec))

/// Range with unit: `lo～hi unit` (zh) or `lo–hi unit` (en).
/// `lang: auto` follows `text.lang` at the call site.
#let qty-range(lo, hi, spec, lang: auto) = {
  let build(l) = {
    let dash = if l == "zh" { "～" } else { "–" }
    box(num(lo) + dash + num(hi) + thin + unit(spec))
  }
  if lang == auto { context build(text.lang) } else { build(lang) }
}
