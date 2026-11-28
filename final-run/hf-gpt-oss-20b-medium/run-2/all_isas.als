sig C {
    genls: set C
}
sig E {
    isas: set C
    all_isas_attr: set C
}
fact GenlsDAG {
    no c: C | c->c in genls^+
    all c: C | #(c.~genls) <= 1
    #( { c: C | c.~genls = none } ) <= 1
}
fact IsasNonEmpty {
    all e: E | some e.isas
}
fact AllIsasAttrConsistent {
    all e: E | e.all_isas_attr = e.isas . genls^*
}
fact NoAncestorInIsas {
    all e: E | all c1, c2: e.isas | (c1 != c2) implies c2 not in (c1 . genls^*)
}