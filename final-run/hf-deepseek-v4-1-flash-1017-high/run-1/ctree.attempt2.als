abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact Symmetric {
  all n1, n2: Node | n2 in n1.neighbors iff n1 in n2.neighbors
}

fact NoSelf {
  all n: Node | n not in n.neighbors
}

fact Connected {
  all n1, n2: Node | n2 in n1.*neighbors
}

fact Acyclic {
  #neighbors = mul[2, #Node - 1]
}