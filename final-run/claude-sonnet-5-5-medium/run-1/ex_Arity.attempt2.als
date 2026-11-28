Reading the description: A, B and C are disjoint sets, and `r` is a total function from each element of A to a relation from B to C. In Alloy, `r` is a field of A, so `r: B -> C` gives each A element a relation from B to C. Making `r` a total function means each A element has exactly one such relation. Since a field is already a function from A, I wrote `r: one (B -> C)`, which means exactly one tuple. A plain field is a set, so that would be too strong.

The cleanest reading is that `r` is a total function from A to relations over B -> C. Each `a.r` is a relation, and the field is total because it is always defined, so the field `r: B -> C` is enough. To make `r` a function from B to C for each A element, I used `B -> one C`, which is total on B. This matches the earlier attempt.

Top-level signatures are disjoint by default, so no extra fact is needed.

sig A {
    r: B -> one C
}
sig B {}
sig C {}