abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact Symmetric {
    neighbors = ~neighbors
}

fact Irreflexive {
    no n: Node | n in n.neighbors
}

fact Connected {
    all a, b: Node | a != b implies b in a.^neighbors
}

fact Acyclic {
    all a, b: Node | b in a.neighbors implies b not in a.(neighbors - (a->b) - (b->a)).^(neighbors - (a->b) - (b->a))
}