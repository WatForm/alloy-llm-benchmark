sig A {
  r: B -> C
}

sig B {}

sig C {}

fact {
  all a: A, b: B | one b.(a.r)
}