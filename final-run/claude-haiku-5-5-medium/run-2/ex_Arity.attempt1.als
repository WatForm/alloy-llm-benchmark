sig A { r: one (B -> C) }
sig B {}
sig C {}

fact Disjoint {
  no A & B
  no B & C
  no A & C
}