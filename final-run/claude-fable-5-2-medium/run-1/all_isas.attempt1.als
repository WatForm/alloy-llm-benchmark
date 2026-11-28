sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

// The inverse of genls is a DAG where every node has at most one parent
// and there is at most one root
fact GenlsInverseForest {
  // acyclic
  no c: C | c in c.^genls
  // every node has at most one parent in ~genls
  all c: C | lone c.(~(~genls))
  // at most one root (a node with no parent in ~genls)
  lone c: C | no (~genls).c
}

fact AllIsasAttr {
  all e: E | e.all_isas_attr = e.isas.*genls
}

fact NoRedundantIsas {
  all e: E | no disj c1, c2: e.isas | c2 in c1.*genls
}