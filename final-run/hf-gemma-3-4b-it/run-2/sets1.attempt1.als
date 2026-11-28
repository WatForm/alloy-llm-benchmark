```alloy
sig Set {}
sig Element {}
ref Set ranges Set
ref Element ranges Element

fact disjoint_sets {
    all urelements(s1, s2) => s1 != s2
}

fact union_not_set {
    exists s1, s2: Set
    s1 != s2
    let u = s1.elements | s2.elements
    u != Set
}
```