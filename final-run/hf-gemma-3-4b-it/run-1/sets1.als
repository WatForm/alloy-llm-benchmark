```alloy
sig Set {}
sig Element {}

fact disjoint_sets {
    all s1, s2: Set | s1 != s2 | not intersects(s1, s2)
}

fact set_element_relation {
    all s: Set | some e: Element | s.elements.contains(e)
}

fact union_not_set {
    forall s1, s2: Set | s1 != s2 |
    s1.elements.union(s2.elements) != Set
}
```