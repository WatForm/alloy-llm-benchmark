abstract sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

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
  all a, b: Node | b in a.*neighbors
}

fact Acyclic {
  all a, b: Node | a in b.neighbors implies a not in b.(neighbors - (a -> b)).^(neighbors - (b -> a))
}