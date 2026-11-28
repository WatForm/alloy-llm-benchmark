```alloy
sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact DisjointE_C {
  no E & C
}

fact GenlsAcyclic {
  no c: C | c in c.^genls
}

fact GenlsInverseForest {
  all x: C | lone x.genls
  lone r: C | no r.genls
}

fact AllIsasAttrDefinition {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact IsasNoReachableOther {
  all e: E | no disj x, y: e.isas | x in y.^genls
}
```