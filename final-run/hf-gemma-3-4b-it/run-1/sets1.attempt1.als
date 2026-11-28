```alloy
sig Set {}
sig Element {}

pre not intersects(Set, Set)

fact sets_elements {
    all s: Set | some e: Element | s.elements.contains(e)
}

fact union_not_set {
    forall s1, s2: Set | s1 != s2 |
    s1.elements.union(s2.elements) != Set
}
```