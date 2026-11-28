sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

fact {
  (all c: C | c not in c.^genls)
  and (all c: C | lone c.genls)
  and (lone c: C | no c.genls)
  and (all e: E | e.all_isas_attr = e.isas.*genls)
  and (all e: E | all x, y: C |
    (x in e.isas and y in e.isas and x != y) implies x not in y.*genls)
}