signature C {
  genls: C
}

signature E {
  isas: C
  all_isas_attr: C
}

disjoint E, C

fact {
  no c : C | c in c.genls^
  all c : C | #c.genls <= 1
  #{c : C | c.genls = none} <= 1
  all e : E | #e.isas >= 1
  all e : E | e.all_isas_attr = e.isas.genls*
  all e : E | no c1, c2 : e.isas | c1 != c2 && c1 in c2.genls*
}