abstract sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  all n, m: Node | (m in n.neighbors) => (n in m.neighbors)
  all n: Node | n not in n.neighbors
  all disj n, m: Node | m in n.^neighbors
  #Node > 0 => #neighbors = 2*(#Node - 1)
}