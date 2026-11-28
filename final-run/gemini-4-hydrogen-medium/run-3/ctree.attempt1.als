abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  all n: Node | n not in n.neighbors
  all n1, n2: Node | n2 in n1.*neighbors
  all u, v: Node | v in u.neighbors implies v not in u.^(neighbors - (u->v + v->u))
}