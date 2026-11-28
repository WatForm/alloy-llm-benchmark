sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

// The inverse of genls is a DAG where every node has at most one parent
// and there is at most one root.
fact InverseGenlsIsForest {
  // acyclic
  no c: C | c in c.^genls
  // every node has at most one parent in the inverse of genls
  all c: C | lone c.genls
  // at most one root (a node with no parent in the inverse of genls)
  lone c: C | no c.genls
}

// all_isas_attr is exactly the set of Cs reachable from isas via zero or more genls steps
fact AllIsasDefinition {
  all e: E | e.all_isas_attr = e.isas.*genls
}

// No element of an E's isas set is reachable from another distinct element of that set
fact IsasNonRedundant {
  all e: E | no disj c1, c2: e.isas | c2 in c1.*genls
}