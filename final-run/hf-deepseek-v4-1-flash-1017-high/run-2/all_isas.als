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
  lone {c: C | no c.genls}
  all e: E | e.all_isas_attr = e.isas + (e.isas).^genls
  all e: E | all c, d: e.isas | c != d implies c not in d.^genls
}