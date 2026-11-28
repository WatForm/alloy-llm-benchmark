abstract sig Color {}

one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact neighborsSymmetric {
  neighbors = ~neighbors
}

fact noSelfNeighbor {
  all n: Node | n not in n.neighbors
}

fact graphAcyclic {
  all n: Node | n not in n.^neighbors
}

fact graphConnected {
  all n, m: Node | m in n.*neighbors
}