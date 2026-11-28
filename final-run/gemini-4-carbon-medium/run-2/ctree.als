abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    neighbors = ~neighbors
    no iden & neighbors
    all disj u, v: Node | v in u.^neighbors
    all u: Node, v: u.neighbors | v not in u.^(neighbors - (u -> v + v -> u))
}