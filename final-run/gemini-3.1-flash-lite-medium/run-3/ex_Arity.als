sig A {}
sig B {}
sig C {}

sig r {
  mapping: A -> B -> C
}

fact {
  all a: A | one r.mapping[a]
}