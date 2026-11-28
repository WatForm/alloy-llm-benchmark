sig Set {
  elements: set Element
}

sig Element {}

fact {
  some disj a, b: Set |
    no c: Set |
      c.elements = a.elements + b.elements
}