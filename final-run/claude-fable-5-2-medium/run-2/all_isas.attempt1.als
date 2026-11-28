sig C {
  genls: set C
}

sig E {
  isas: some C,
  all_isas_attr: set C
}

// The inverse of genls is a directed acyclic graph where every node has
// at most one parent and there is at most one root
fact InverseGenlsForest {
  // acyclic
  no c: C | c in c.^genls
  // every node has at most one parent in ~genls
  all c: C | lone c.genls
  // at most one root (node without a parent in ~genls)
  lone c: C | no c.genls
}

// all_isas_attr is exactly the set of C reachable in zero or more genls steps from isas
fact AllIsasDefinition {
  all e: E | e.all_isas_attr = e.isas.*genls
}

// no element of isas is reachable via genls from another distinct element of isas
fact IsasNonRedundant {
  all e: E | no disj c1, c2: e.isas | c2 in c1.*genls
}