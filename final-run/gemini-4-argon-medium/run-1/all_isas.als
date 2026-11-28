sig C {
    genls: set C
}

sig E {
    isas: some C,
    all_isas_attr: set C
}

fact {
    // The inverse of "genls" forms a directed acyclic graph
    no iden & ^( ~genls )
    
    // every node has at most one parent (in ~genls, so at most one incoming edge in ~genls, meaning at most one outgoing edge in genls)
    all c: C | lone c.genls
    
    // and there is at most one root (a node with no parent in ~genls)
    lone c: C | no c.genls

    // The set of "C"s related to an individual "E" using "all_isas_attr"
    all e: E | e.all_isas_attr = e.isas.*genls

    // No element of its "isas" set is reachable by zero or more "genls" steps from another distinct element of its "isas" set
    all e: E | all disj c1, c2: e.isas | c2 not in c1.*genls
}