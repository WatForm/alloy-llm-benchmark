enum Color { Red, Blue }

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    neighbors = ~neighbors
    no iden & neighbors
    all n1, n2: Node | n1 in n2.*neighbors
    all n1, n2: Node | n2 in n1.neighbors implies n2 not in n1.^(neighbors - (n1 -> n2) - (n2 -> n1))
}