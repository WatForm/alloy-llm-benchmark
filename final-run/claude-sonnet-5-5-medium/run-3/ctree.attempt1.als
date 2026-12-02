abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact Symmetric {
  neighbors = ~neighbors
}

fact Irreflexive {
  no n: Node | n in n.neighbors
}

fact Connected {
  all n, m: Node | m in n.*neighbors
}

fact Acyclic {
  all n: Node | all m: n.neighbors | n not in m.^(neighbors - (m -> n) - (n -> m)) 
}