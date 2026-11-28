sig E {}

sig C {
    genls: set C
}

fact {
    // The inverse of "genls" forms a directed acyclic graph
    all c: C | lone c.genls

    // Every node has at most one parent
    all c1, c2: C | c1.genls = c2.genls implies c1 = c2

    // There is at most one root
    one r: C | no r.genls
}

sig E {
    isas: set C,
    all_isas_attr: set C
}

fact {
    // The set of "C"s related to an individual "E" using "all_isas_attr"
    all e: E | e.all_isas_attr = (e.isas.genls.*) + e.isas

    // For every element of "E", no element of its "isas" set is reachable by "genls" from another distinct element of its "isas" set
    all e: E | all c1, c2: e.isas | c1 != c2 implies no c1.genls.* & c2.isas
}