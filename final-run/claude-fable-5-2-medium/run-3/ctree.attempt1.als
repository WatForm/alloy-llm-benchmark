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
  all disj a, b: Node | b in a.^neighbors
}

fact Acyclic {
  all a: Node, b: a.neighbors |
    b not in a.^(neighbors - (a -> b) - (b -> a))
}