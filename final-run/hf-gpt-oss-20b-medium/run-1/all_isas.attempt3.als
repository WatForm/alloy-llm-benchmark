disj sig E {
    isas: set C
    all_isas_attr: set C
}
disj sig C {
    genls: set C
}
fact {
    // at most one parent per C element
    all c: C | #(c.~genls) <= 1
    // at most one root
    #{c: C | no c.~genls} <= 1
    // acyclic graph
    all c: C | no c in c.^genls
    // each E has at least one isas
    all e: E | some e.isas
    // equality of all_isas_attr and ancestors via genls
    all e: E | e.all_isas_attr = e.isas . genls*
    // uniqueness of isas ancestor sets
    all e: E |
        all c1, c2: e.isas |
            c1 != c2 implies (c1 !in c2.genls*) && (c2 !in c1.genls*)
}