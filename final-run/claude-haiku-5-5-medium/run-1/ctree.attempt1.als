abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact Symmetric {
  all n, m: Node | m in n.neighbors implies n in m.neighbors
}

fact NoSelfNeighbors {
  all n: Node | n not in n.neighbors
}

fact Connected {
  all a, b: Node | a != b implies b in a.^neighbors
}

fact Acyclic {
  all a, b: Node | b in a.neighbors implies b not in a.^(neighbors - (a->b + b->a))
}