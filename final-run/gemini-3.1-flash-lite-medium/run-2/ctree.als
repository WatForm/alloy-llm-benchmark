abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  all n1, n2: Node | n1 in n2.neighbors iff n2 in n1.neighbors
  all n: Node | n not in n.neighbors
  all n: Node | n not in n.^neighbors
  Node in Node.*neighbors
}