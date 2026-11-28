signature E {
  isas: C
  all_isas_attr: C
}

signature C {
  genls: C
}

disjoint E, C

fact {
  all c: C | #c.genls <= 1
  no c: C | c in c.genls^
  # {c: C | c.genls = none} <= 1
  all e: E | #e.isas >= 1
  all e: E | e.all_isas_attr = e.isas.genls*
  all e: E | no c1, c2: e.isas | c1 != c2 && c1 in c2.genls*
}