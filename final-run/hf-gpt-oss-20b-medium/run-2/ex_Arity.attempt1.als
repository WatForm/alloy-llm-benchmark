sig A {}
sig B {}
sig C {}

r: A -> (B -> C)

fact {
  all a: A | one r[a]
}