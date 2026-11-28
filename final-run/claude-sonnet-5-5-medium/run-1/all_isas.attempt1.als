sig C {
    genls: set C
}

sig E {
    isas: some C,
    all_isas_attr: set C
}

fact disjointSets {
    no E & C
}

fact genlsInverseTree {
    no c: C | c in c.^genls
    all c: C | lone genls.c
    lone c: C | no genls.c
}

fact allIsasAttrDef {
    all e: E | e.all_isas_attr = e.isas.*genls
}

fact noRedundantIsas {
    all e: E | all c: e.isas | no d: e.isas - c | c in d.*genls
}