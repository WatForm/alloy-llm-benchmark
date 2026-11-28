sig C {
  genls : set C
}

sig E {
  isas : set C,
  all_isas_attr : set C
}

fact {
  // the inverse of genls forms a directed acyclic graph
  no iden & ^genls

  // every node has at most one parent
  all c : C | lone c.genls

  // there is at most one root
  lone { c : C | no c.genls }

  // each E is related by isas to one or more C
  all e : E | some e.isas

  // all_isas_attr is the reflexive transitive closure of genls from isas
  all e : E | e.all_isas_attr = e.isas.*genls

  // no isas element is reachable from another distinct isas element
  all e : E | all disj a, b : e.isas | a not in b.^genls
}