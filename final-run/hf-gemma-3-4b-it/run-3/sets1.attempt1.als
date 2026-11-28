```alloy
sig Set {}
sig Element {}

int: Set < Element

ref PairSet: Set -> Set
select PairSet(s) {
  s.elements | s.elements
}

pre not PairSet(any)
post forall s: Set, t: Set (PairSet(s) | PairSet(t) => s != t and s.elements | t.elements)
```