sig A {
  r: one RelBC
}

sig B {}
sig C {}

sig RelBC {
  rel: B -> C
}

disj A, B, C