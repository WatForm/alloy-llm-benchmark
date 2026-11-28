sig E {
    isas: some C,
    all_isas_attr: set C
}

sig C {
    genls: set C
}

fact {
    // The inverse of genls is acyclic (DAG)
    no c: C | c in c.^genls

    // In the inverse of genls, every node has at most one parent
    // Parent of c in ~genls is c.genls
    all c: C | lone c.genls

    // In the inverse of genls, there is at most one root
    // Root = node with no parent = node with no genls
    lone {c: C | no c.genls}

    // all_isas_attr equals the reflexive transitive closure of genls from isas
    all e: E | e.all_isas_attr = e.isas.*genls

    // No element of isas is reachable via zero or more genls steps from another distinct isas element
    all e: E, c1, c2: e.isas | c1 != c2 implies c2 not in c1.*genls
}