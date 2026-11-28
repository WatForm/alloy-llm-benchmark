sig A { r: B -> C }
sig B {}
sig C {}

fact total { all a: A | some a.r }