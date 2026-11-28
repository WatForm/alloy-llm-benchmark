```alloy
sig E {
  isas: set C,
  all_isas_attr: set C
}

sig C {
  genls: set C
}

fact DisjointSets {
  no E & C
}

fact GenlsDAG {
  // every node has at most one parent in the inverse of genls
  all c: C | lone c.genls
  // the inverse of genls is acyclic
  no c: C | c in c.^genls
  // at most one root in the inverse of genls
  lone {c: C | no c.genls}
}

fact IsasNonEmpty {
  all e: E | some e.isas
}

fact AllIsasAttrDefinition {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact IsasNoRedundancy {
  all e: E | no disj c1, c2: e.isas | c2 in c1.*genls
}
```