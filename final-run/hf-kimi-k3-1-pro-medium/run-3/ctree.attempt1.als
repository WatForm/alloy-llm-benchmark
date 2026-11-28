abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact SymmetricNeighbors {
    neighbors = ~neighbors
}

fact NoSelfNeighbors {
    no iden & neighbors
}

fact Connected {
    all n, m: Node | m in n.*neighbors
}

fact Acyclic {
    no n: Node | n in n.^neighbors
}