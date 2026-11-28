sig Color {}

one sig Red, Blue extends Color {}

fact { Color = Red + Blue }

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no iden & neighbors
}

fact {
  all n: Node | Node = n.*neighbors
}

fact {
  all n, m: Node |
    m in n.neighbors implies
      m not in n.*(neighbors - (n->m + m->n))
}