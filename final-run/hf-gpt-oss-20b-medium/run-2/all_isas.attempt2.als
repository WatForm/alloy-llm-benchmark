sig C {
  genls: set C
}

sig E {
  isas: set C
  all_isas_attr: set C
}

fact {
  // No cycles in genls
  no c: C | c->c in genls^+
  // Each C has at most one parent
  all c: C | #(c.~genls) <= 1
  // At most one root
  #( { c: C | c.~genls = none } ) <= 1
}

fact {
  // Each E has at least one isas
  all e: E | some e.isas
  // E's all_isas_attr equals the transitive closure of its isas via genls
  all e: E | e.all_isas_attr = e.isas . genls^*
  // No ancestor relation between distinct isas elements for any E
  all e: E | all c1, c2: e.isas | c1 != c2 implies c2 not in (c1 . genls^*)
}