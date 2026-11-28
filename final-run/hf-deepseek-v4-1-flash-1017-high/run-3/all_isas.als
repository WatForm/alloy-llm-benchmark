sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact {
  no (E & C)
  all c: C | lone c.genls
  no c: C | c in c.^genls
  # { c: C | no c.genls } <= 1
  all e: E | e.all_isas_attr = e.isas.(*genls)
  all e: E | all x, y: e.isas | x != y => x not in y.(*genls)
}