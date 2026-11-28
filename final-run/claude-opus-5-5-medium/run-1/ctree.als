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
  no n: Node | n in n.neighbors
}

fact Connected {
  all n, m: Node | m in n.*neighbors
}

fact Acyclic {
  all a, b: Node | b in a.neighbors implies b not in a.^(neighbors - (a -> b) - (b -> a))
}