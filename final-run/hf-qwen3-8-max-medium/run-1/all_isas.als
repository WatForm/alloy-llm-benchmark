sig C {
    genls: set C
}

sig E {
    isas: some C,
    all_isas_attr: set C
}

fact {
    -- inverse of genls is acyclic
    no c: C | c in c.^genls

    -- every node has at most one parent in the inverse of genls
    all c: C | lone c.genls

    -- at most one root in the inverse of genls
    lone c: C | no c.genls

    -- all_isas_attr equals zero or more genls steps from isas
    all e: E | e.all_isas_attr = e.isas.*genls

    -- no isas element reachable via zero or more genls steps from another distinct isas element
    all e: E, c1, c2: e.isas | c1 != c2 implies c2 not in c1.*genls
}