sig A {
  r: B -> C
}

sig B {}

sig C {}

fact {
  disj[A, B, C]
}