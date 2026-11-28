sig B {}
sig C {}
sig A {
    r: B -> C
}
fact {
    all a: A | some a.r
}