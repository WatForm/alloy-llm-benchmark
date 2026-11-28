sig E, C {}
fact {
    all c: C | all disj c1, c2: c.genls | c1 != c2
    all c: C | c not in c.^genls
    lone {c: C | no c.genls}
}
sig C {
    genls: set C
}
sig E {
    isas: some C,
    all_isas_attr: set C
}
fact {
    all e: E | e.all_isas_attr = {c: C | some c_prime: e.isas | c in c_prime.*genls}
    all e: E | all disj c1, c2: e.isas | c1 not in c2.*genls
}