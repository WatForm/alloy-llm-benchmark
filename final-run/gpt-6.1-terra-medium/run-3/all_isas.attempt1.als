sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact {
  no c: C | c in c.^genls
  all c: C | lone c.genls
  lone { c: C | no c.genls }

  all e: E | {
    e.all_isas_attr = e.isas.*genls
    all disj a, b: e.isas | a not in b.*genls
  }
}