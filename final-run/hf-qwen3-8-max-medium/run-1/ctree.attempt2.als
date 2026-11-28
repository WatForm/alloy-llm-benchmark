enum Color { Red, Blue }

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    ~neighbors = neighbors
    no iden & neighbors
    all n1, n2: Node | n2 in n1.*neighbors
    all S: set Node | #S > 1 => (some n: S | lone (n.neighbors & S))
}