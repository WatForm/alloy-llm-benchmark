sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

fact genlsInverseIsTree {
  -- acyclic
  all c: C | c not in c.^genls
  -- every node has at most one parent in the inverse graph
  all c: C | lone c.genls
  -- at most one root
  lone c: C | no c.genls
}

fact allIsasAttrDef {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact isasMinimal {
  all e: E | no disj a, b: e.isas | b in a.*genls
}