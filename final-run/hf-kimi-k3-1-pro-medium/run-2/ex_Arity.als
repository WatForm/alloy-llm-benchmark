sig A {
  r: B -> C
}

sig B {}

sig C {}

fact {
  no A & B
  no A & C
  no B & C
}