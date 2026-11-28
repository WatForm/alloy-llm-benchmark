sig C {
  genls : set C
}

sig E {
  isas : set C,
  all_isas_attr : set C
}

fact {
  // The inverse of genls forms a DAG
  // in which every node has at most one parent
  all c : C | lone c.genls

  // There is at most one root
  lone (C - C.genls)

  // Acyclic
  all c : C | c not in c.^genls

  // Each element of E is related by isas to one or more elements of C
  all e : E | some e.isas

  // all_isas_attr is the closure of isas under genls
  all e : E | e.all_isas_attr = e.isas.*genls

  // No element of isas is reachable via genls from another distinct element of isas
  all e : E | no disj a, b : e.isas | b in a.*genls
}