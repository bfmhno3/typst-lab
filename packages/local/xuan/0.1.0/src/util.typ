// Small helpers shared by every other module.

/// Flatten content to a plain string.
#let plain-text(it) = {
  if type(it) == str {
    it
  } else if type(it) == content {
    if it.has("text") {
      it.text
    } else if repr(it.func()) == "space" {
      " "
    } else if it.has("children") {
      let parts = it.children.map(plain-text)
      if parts.len() == 0 { "" } else { parts.join() }
    } else if it.has("child") {
      plain-text(it.child)
    } else if it.has("body") {
      plain-text(it.body)
    } else {
      ""
    }
  } else {
    ""
  }
}

/// Wrap a single value in an array; arrays pass through.
#let ensure-array(x) = if type(x) == array { x } else { (x,) }

/// `default` when `value` is `auto` or `none`.
#let pick(value, default) = {
  if value == auto or value == none { default } else { value }
}
