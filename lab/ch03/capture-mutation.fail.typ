// Variables from outside a function are read-only inside it.
#let count = 0
#let bump() = {
  count += 1
}
#bump()
