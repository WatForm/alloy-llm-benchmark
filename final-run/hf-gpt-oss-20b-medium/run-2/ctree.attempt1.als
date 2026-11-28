enum Color { Red, Blue }

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    all n, m: Node | n in m.neighbors iff m in n.neighbors
    all n: Node | n not in n.neighbors
    all n, m: Node | n != m => m in n.neighbors+
    let e = Node.neighbors
    #e = 2 * (#Node - 1)
}