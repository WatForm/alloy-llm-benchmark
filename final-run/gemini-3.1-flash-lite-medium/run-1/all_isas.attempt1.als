disj sig E, C {
}

sig C {
  genls: set C
}

{
  all c: C | lone c.~genls
  lone {c: C | no c.~genls}
  all c: C | c not in c.^genls
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

{
  all e: E | e.all_isas_attr = e.isas.*genls
  all e: E | all disj i1, i2: e.isas | i1 not in i2.*genls
}