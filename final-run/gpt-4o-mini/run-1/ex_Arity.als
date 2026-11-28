sig A {}

sig B {}

sig C {}

fun r: A -> B -> C {}

fact {
    // Disjoint sets
    A.disj B
    A.disj C
    B.disj C
    
    // Total function r from A to B and then to C
    all a: A | one r.a
}