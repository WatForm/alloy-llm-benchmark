sig A {}

sig B {}

sig C {}

fact {
    // Disjoint sets
    A.no = 0 implies B.no = 0
    A.no = 0 implies C.no = 0
    B.no = 0 implies C.no = 0
    
    // Total function r from B to C
    all a: A | one r.a
}

fun r: A -> B -> C {}