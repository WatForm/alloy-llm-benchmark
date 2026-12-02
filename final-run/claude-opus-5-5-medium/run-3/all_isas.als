sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

fact GenlsInverseIsTree {
  -- acyclic
  no c: C | c in c.^genls
  -- every node has at most one parent in the inverse of genls
  all c: C | lone c.genls
  -- at most one root
  lone c: C | no c.genls
}

fact AllIsasAttrDef {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact IsasMinimal {
  all e: E | all disj c1, c2: e.isas | c2 not in c1.*genls
}