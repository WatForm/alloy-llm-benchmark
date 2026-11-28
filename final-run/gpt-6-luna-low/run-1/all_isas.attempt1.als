sig E {}
sig C {}

sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact {
  no iden & ^genls
  all c: C | lone c.genls
  lone {c: C | no c.genls}

  all e: E |
    e.all_isas_attr = e.isas.*genls

  all e: E |
    all disj c, d: e.isas |
      d not in c.*genls
}