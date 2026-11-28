sig A {}
sig B {}
sig C {}
fun r: A -> (B -> C) {}

fact { A <= :r }