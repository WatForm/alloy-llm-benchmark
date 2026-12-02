sig E {
  isas: some C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact Disjoint {
  no E & C
}

fact GenlsInverseIsDAG {
  // every node has at most one parent in the inverse of genls
  all c: C | lone c.genls
  // at most one root in the inverse of genls
  lone { c: C | no c.genls }
  // acyclic
  no c: C | c in c.^genls
}

fact AllIsasAttrDefinition {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact IsasNoRedundancy {
  all e: E | no c1, c2: e.isas | c1 != c2 and c2 in c1.*genls
}