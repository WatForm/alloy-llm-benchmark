enum Color {Red, Blue}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    /* Symmetry of neighbors */
    all n, m: Node | n in m.neighbors iff m in n.neighbors

    /* No node is a neighbor of itself */
    all n: Node | n not in n.neighbors

    /* Graph is connected */
    all n, m: Node | n != m implies n in m.^neighbors

    /* Graph is acyclic */
    all n: Node | n not in n.^neighbors
}