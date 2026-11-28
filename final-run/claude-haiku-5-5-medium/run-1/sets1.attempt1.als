```alloy
sig Set {
  elements: set Element
}

sig Element {}

fact Disjoint {
  no Set & Element
}

fact SomePairUnionNotSet {
  some disj s1, s2: Set | no s: Set | s.elements = s1.elements + s2.elements
}
```