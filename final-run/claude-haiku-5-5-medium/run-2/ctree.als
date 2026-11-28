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
  no n: Node | n in n.neighbors
}

fact ConnectedAndAcyclic {
  all n, m: Node | m in n.*neighbors
  #neighbors = sub[mul[2, #Node], 2]
}