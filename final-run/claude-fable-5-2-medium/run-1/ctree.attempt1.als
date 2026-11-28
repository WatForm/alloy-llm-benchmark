abstract sig Color {}

one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact Symmetric {
  neighbors = ~neighbors
}

fact NoSelfLoops {
  no iden & neighbors
}

fact Connected {
  all n: Node | Node in n.*neighbors
}

fact Acyclic {
  all n: Node, m: n.neighbors |
    m not in n.^(neighbors - (n -> m) - (m -> n))
}