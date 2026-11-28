abstract sig Color {}

one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no (iden & neighbors)
}

fact {
  all n: Node | Node in n.*neighbors
}

fact {
  all disj n, m: Node |
    m in n.neighbors implies
      m not in n.^(neighbors - (n->m + m->n))
}