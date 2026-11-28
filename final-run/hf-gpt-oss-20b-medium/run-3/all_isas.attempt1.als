sig C {
    genls: set C
}
sig E {
    isas: set C,
    all_isas_attr: set C
}
fact {
    all e: E | some e.isas

    all c: C | #(c.~genls) <= 1

    no c: C | c in c.genls+

    #( {c: C | no (c.~genls)} ) <= 1

    all e: E | e.all_isas_attr = e.isas . genls*

    all e: E |
        all c1, c2: C |
            (c1 in e.isas && c2 in e.isas && c1 != c2) implies
                c1 not in c2.genls*
}