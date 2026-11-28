sig Node {
    neighbors : set Node
    color : Color
}

color Color {
    Red, Blue
}

var prop Node {
    neighbors : set Node
    color : Color
}

pred neighbors_symmetric {
    for all n : Node, m : Node, neighbors(n) <-> neighbors(m)
}

pred no_self_loop {
    for all n : Node, neighbors(n) <-> (neighbors(n) - {n})
}

pred connected_acyclic {
    all n : Node, all m : Node, connected(n, m) /\ acyclic(n, m)
}

pred connected {
    all x, y : Node, connected(x,y)
}

pred acyclic {
    all x, y : Node, acyclic(x,y)
}

run connected on Node
run acyclic on Node