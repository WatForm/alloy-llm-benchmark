abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no n: Node | n in n.neighbors
  all n1, n2: Node | n2 in n1.*neighbors
  all a, b: Node | (b in a.neighbors) implies (b not in a.^((neighbors - (a->b) - (b->a))))
}