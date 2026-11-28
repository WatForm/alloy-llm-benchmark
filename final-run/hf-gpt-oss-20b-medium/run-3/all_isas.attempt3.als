sig C {
    genls: set C
}

sig E {
    isas: set C
    all_isas_attr: set C
}

fact {
    all e: E | some e.isas
    all c: C | #(c.~genls) <= 1
    all c: C | not (c in c.genls+)
    #(c: C | #(c.~genls) == 0) <= 1
    all e: E | e.all_isas_attr = e.isas . genls*
    all e: E |
        all c1, c2: C |
            (c1 in e.isas and c2 in e.isas and c1 != c2) implies
                !(c2 in c1.genls*)
}