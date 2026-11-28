abstract sig E {}

abstract sig C {
    genls: set C
}

fact {
    // Each element of C is related by genls to zero or more elements of C
    all c: C | no c.genls & C
}

fact {
    // Directed acyclic graph properties
    all c1, c2: C | (c1 in c2.genls) implies c1 != c2
    no c: C | c in c.genls
}

fact {
    // Each element of E is related by isas to one or more elements of C
    all e: E | some c: C | c in e.isas
}

fact {
    // Each element of E is also related by all_isas_attr to zero or more elements of C
    all e: E | no c: C | c in e.all_isas_attr
}

fact {
    // The set of C's related to an individual E using all_isas_attr
    // is equal to the set of C's reachable from isas via genls
    all e: E | 
        e.all_isas_attr = e.isas + (e.isas.genls)
}

fact {
    // For every element of E, constraints on isas sets
    all e: E | 
        all c1, c2: C | (c1 in e.isas and c2 in e.isas and c1 != c2) implies no c1.genls & c2.genls
}