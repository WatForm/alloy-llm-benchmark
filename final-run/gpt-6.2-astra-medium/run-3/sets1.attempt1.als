sig Element {}

sig Set {
  elements: set Element
}

fact {
  some disj a, b: Set |
    no c: Set | c.elements = a.elements + b.elements
}