sig B {}
sig C {}
sig Rel {
  rel: B -> C
}
sig A {
  r: one Rel
}
disjoint A, B, C