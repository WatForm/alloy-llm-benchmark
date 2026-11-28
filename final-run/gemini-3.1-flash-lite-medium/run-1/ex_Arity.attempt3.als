sig A, B, C {}
fact {
  no A & B
  no A & C
  no B & C
}
sig A {
  r: B -> C
}