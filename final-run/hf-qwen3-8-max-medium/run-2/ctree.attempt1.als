abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  all n1, n2: Node | n2 in n1.neighbors iff n1 in n2.neighbors
  all n: Node | n not in n.neighbors
  all n1, n2: Node | n2 in n1.*neighbors
  #Node > 0 implies #neighbors = 2 * (#Node - 1)
}