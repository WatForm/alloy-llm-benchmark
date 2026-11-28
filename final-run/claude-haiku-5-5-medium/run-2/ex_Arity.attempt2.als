```alloy
sig A { r: set (B -> C) }
sig B {}
sig C {}

fact Disjoint {
  no A & B
  no B & C
  no A & C
}
```