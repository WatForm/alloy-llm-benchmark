sig E {
  isas: set C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact Model {
  all c: C | lone c.genls
  lone { c: C | no c.genls }
  no iden & ^(~genls)

  all e: E | some e.isas
  all e: E | e.all_isas_attr = e.isas.*genls

  all e: E |
    no disj c, d: e.isas | d in c.*genls
}