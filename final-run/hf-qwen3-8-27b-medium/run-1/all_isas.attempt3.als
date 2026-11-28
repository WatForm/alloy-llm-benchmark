sig C {
    genls: C
}

sig E {
    isas: C
    all_isas_attr: C
}

fact {
    all c: C | #c.genls <= 1
    #(C - C.genls) <= 1
    no c: C | c in c.genls+
    all e: E | some e.isas
    all e: E | e.all_isas_attr = e.isas.genls.*
    no e: E, c1, c2: e.isas | c1 != c2 && c1 in c2.genls.*
}