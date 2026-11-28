abstract sig E {}

abstract sig C {
    genls: set C
}

fact {
    // Each element of C is related by genls to zero or more elements of C
    // This implies genls is a relation from C to C
    all c: C | no c.genls & C
}

fact {
    // Each C has at most one parent (implying a DAG)
    // The inverse of genls must form a directed acyclic graph
    all c1, c2: C | c1 in c2.genls implies c1 != c2
}

fact {
    // There is at most one root
    one root: C | no c: C | root in c.genls
}

fact {
    // Each element of E is related by isas to one or more elements of C
    all e: E | one or more c: C | e.isas = c
}

fact {
    // Each element of E is also related by all_isas_attr to zero or more elements of C
    all e: E | no c: C | e.all_isas_attr = c
}

fact {
    // The set of C's related to an individual E using all_isas_attr
    // is equal to the set of C's reachable from isas via genls
    all e: E | 
        all c: C | e.all_isas_attr = (e.isas.genls) + e.isas
}

fact {
    // For every element of E, there is no element of its isas set 
    // that is reachable by zero or more genls steps from another distinct element of its isas set
    all e: E | 
        all c1, c2: C | (c1 in e.isas and c2 in e.isas and c1 != c2) implies no c1.genls in c2.genls
}