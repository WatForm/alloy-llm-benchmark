sig A {}
sig B {}
sig C {}

sig r {
    r: A -> (B -> C)
    all a: A | a.r != none
}