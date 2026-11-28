sig C {
  genls: set C
}

sig E {
  isas: set C,
  all_isas_attr: set C
}

fact {
  // the inverse of genls forms a directed acyclic graph:
  // acyclic
  no c: C | c in c.^genls
  // every node has at most one parent
  all c: C | lone c.genls
  // there is at most one root
  lone c: C | no c.genls

  // each element of E is related by isas to one or more elements of C
  all e: E | some e.isas

  // all_isas_attr equals the reflexive-transitive closure of genls
  // applied to the isas elements
  all e: E | e.all_isas_attr = e.isas.*genls

  // no element of the isas set of an E is reachable by zero or more
  // genls steps from another distinct element of its isas set
  all e: E | no disj c1, c2: e.isas | c1 in c2.*genls
}