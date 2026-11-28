듯thought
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
    
    // Every node has at most one parent in the inverse of "genls"
    all c: C | lone (~genls).c
    
    // There is at most one root in the inverse of "genls"
    lone c: C | no (~genls).c
    
    // Definition of all_isas_attr
    all e: E | e.all_isas_attr = (e.isas).*genls
    
    // No redundancy in isas with respect to genls
    all e: E | no disj c1, c2: e.isas | c1 in c2.*genls
}