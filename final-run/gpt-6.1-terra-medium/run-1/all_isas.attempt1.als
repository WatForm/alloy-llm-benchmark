sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact {
  all c: C | c not in c.^genls
  all c: C | lone c.genls
  lone c: C | no c.genls

  all e: E | {
    e.all_isas_attr = e.isas.*genls
    no disj c1, c2: e.isas | c2 in c1.*genls
  }
}