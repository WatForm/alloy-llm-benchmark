sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

fact GenlsInverseIsDAGTree {
  -- acyclic
  all c: C | c not in c.^genls
  -- every node has at most one parent in the inverse of genls
  all c: C | lone c.genls
  -- at most one root
  lone c: C | no c.genls
}

fact AllIsasAttrDef {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact MinimalIsas {
  all e: E | all disj a, b: e.isas | a not in b.*genls
}