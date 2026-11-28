sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact SymmetricNeighbors {
    all n, m: Node | (n in m.neighbors) iff (m in n.neighbors)
}

fact NoSelfNeighbors {
    all n: Node | n not in n.neighbors
}

fact ConnectedAndAcyclic {
    all n, m: Node | n != m => m in n.*neighbors
    no n: Node | n in n.*neighbors
}