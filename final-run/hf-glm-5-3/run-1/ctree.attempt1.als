abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact GraphProperties {
  neighbors = ~neighbors
  no iden & neighbors
  all n: Node | Node - n in n.^neighbors
  all disj a, b: Node |
    b in a.neighbors implies a not in b.^(neighbors - (a->b + b->a))
}