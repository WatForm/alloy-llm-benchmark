sig E {}
sig C {}

fact { disj E, C }

sig genls: C -> C {}
sig isas: E -> C {}
sig all_isas_attr: E -> C {}

fact {
    all c: C | c !in c.genls+
    all c: C | |c.genls| <= 1
    |{c: C | c.genls = none}| <= 1
    all e: E | some e.isas
    all e: E | e.all_isas_attr = e.isas.genls*
    all e: E | all c1, c2: e.isas | c1 != c2 => c2 !in c1.genls*
}