abstract sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact ColorElements {
  Color = Red + Blue and Red != Blue
}

fact SymmetricNeighbors {
  all n, m: Node | (m in n.neighbors) implies (n in m.neighbors)
}

fact NoSelfNeighbors {
  all n: Node | n not in n.neighbors
}

fact Connected {
  all n, m: Node | (n = m) or (m in n.^neighbors)
}

fact Acyclic {
  no S: set Node |
    some S and (all n: S | #(n.neighbors & S) > 1)
}