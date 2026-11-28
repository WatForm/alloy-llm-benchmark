abstract sig Root {}
sig E extends Root {
    isas: some C,
    all_isas_attr: set C
}
sig C extends Root {
    genls: set C
}
fact {
    all c: C | lone c.~genls
    all c: C | no c.~genls & ^(~genls)
    lone c: C | no c.genls
    all e: E | e.all_isas_attr = {c: C | some c_prime: e.isas | c in c_prime.*genls}
    all e: E | all disj c1, c2: e.isas | c1 not in c2.*genls and c2 not in c1.*genls
}