sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

fact {
  no c: C | c in c.^genls
  all c: C | lone c.genls
  lone c: C | no c.genls
}

fact {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact {
  all e: E |
    all disj c1, c2: C |
      (c1 in e.isas and c2 in e.isas) implies c2 not in c1.*genls
}