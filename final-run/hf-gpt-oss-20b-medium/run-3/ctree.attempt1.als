sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node
    color: one Color
}

fact {
    // symmetry
    all n m: Node | n in m.neighbors <=> m in n.neighbors
    // no self
    all n: Node | n not in n.neighbors
    // connected
    all n m: Node | m in n.*neighbors
    // acyclic
    all n: Node | n not in n.^neighbors
}