sig E {}
sig C {}
sig genls: C -> C {}
sig isas: E -> C {}
sig all_isas_attr: E -> C {}

fact {
    all c: C | #c.genls <= 1
    #(C - genls.'C) <= 1
    no c: C | c in c.genls+
    all e: E | some e.isas
    all e: E | e.all_isas_attr = e.isas.genls.*
    no e: E, c1, c2: e.isas | c1 != c2 && c1 in c2.genls.*
}