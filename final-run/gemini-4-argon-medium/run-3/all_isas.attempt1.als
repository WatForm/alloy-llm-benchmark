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
    
    // every node has at most one parent (in ~genls, so at most one incoming edge in ~genls, meaning at most one genls)
    all c: C | lone ( ~genls ).c
    
    // there is at most one root (in ~genls, a node with no incoming edges)
    lone { c: C | no ( ~genls ).c }

    // all_isas_attr definition
    all e: E | e.all_isas_attr = (e.isas).*genls

    // no element of isas is reachable by zero or more genls steps from another distinct element of isas
    all e: E | all disj c1, c2: e.isas | c1 not in c2.*genls
}