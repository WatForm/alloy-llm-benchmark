abstract sig Obj {}
sig A, B, C extends Obj {}

Wait: that adds an extra signature. Disjoint sets without a parent: top-level sigs are already disjoint.

sig A {
  r: B -> C
}
sig B {}
sig C {}

"r" is a total function from A to relations B->C. As a field r: B -> C, a function from A to (B->C) relation: each element of A has some relation. "Total function" means one relation per A, which is the field semantic. Using `r: one (B -> C)` would force a single relation, which is not a total function on B. Per the description, r is a total function A to relations, so I'll declare the field with multiplicity `set`, which is implicit in the arrow.

sig A {
  r: B -> C
}
sig B {}
sig C {}

Output only the code:

sig A {
  r: B -> C
}
sig B {}
sig C {}