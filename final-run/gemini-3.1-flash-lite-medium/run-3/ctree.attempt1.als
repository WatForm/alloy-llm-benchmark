enum Color { Red, Blue }

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    all n1, n2: Node | n1 in n2.neighbors => n2 in n1.neighbors
    all n: Node | n not in n.neighbors
    all n1, n2: Node | n1 in n2.*neighbors
    all n: Node | n not in n.^neighbors
}