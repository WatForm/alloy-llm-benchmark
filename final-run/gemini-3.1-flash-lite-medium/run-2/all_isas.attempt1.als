disj sig E, C {}
sig C {
    genls: set C
}
sig E {
    isas: some C,
    all_isas_attr: set C
}
fact {
    no iden & ^(~genls)
    all c: C | lone c.genls
    lone {c: C | no c.genls}
    all e: E | e.all_isas_attr = {c: C | some c_prime: e.isas | c in c_prime.*genls}
    all e: E | all c1, c2: e.isas | c1 != c2 implies c1 not in c2.^genls
}