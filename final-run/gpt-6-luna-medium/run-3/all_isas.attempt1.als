sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact {
  no E & C

  no iden & ^(~genls)
  all c: C | lone (~genls).c
  lone { c: C | no (~genls).c }

  all e: E | e.all_isas_attr = e.isas.*genls
  all e: E | no disj c, d: e.isas | d in c.*genls
}