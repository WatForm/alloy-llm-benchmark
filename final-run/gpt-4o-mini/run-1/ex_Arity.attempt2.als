sig A {}

sig B {}

sig C {}

fact {
    // Disjoint sets
    A.disj B
    A.disj C
    B.disj C
    
    // Total function r from A to B and then to C
    all a: A | one r.a
}

fun r: A -> B -> C {}