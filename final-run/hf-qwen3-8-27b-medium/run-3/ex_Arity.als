sig A {}
sig B {}
sig C {}
sig r: A -> B -> C {
  all a: A | a in r.1
}