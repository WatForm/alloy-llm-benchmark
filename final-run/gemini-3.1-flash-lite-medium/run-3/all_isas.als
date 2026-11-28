sig E {}
sig C {}

fact {
    no E & C
}

sig Model {
    genls: C -> C,
    isas: E -> some C,
    all_isas_attr: E -> C
}

fact {
    all m: Model | {
        all c: C | lone (m.genls.c)
        acyclic[m.genls]
        lone { c: C | no m.genls.c }
        all e: E | m.all_isas_attr[e] = { c: C | some c_start: e.(m.isas) | c in c_start.*(m.genls) }
        all e: E | all disj c1, c2: e.(m.isas) | c1 not in c2.*(m.genls)
    }
}

pred acyclic[r: C -> C] {
    all c: C | c not in c.^r
}