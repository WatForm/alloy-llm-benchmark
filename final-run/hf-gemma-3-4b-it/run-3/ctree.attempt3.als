```alloy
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

run Node {
    neighbors = neighbors
    color = color
}

pred neighbors_symmetric {
    all n, m : Node, neighbors(n) <-> neighbors(m)
}

pred no_self_loop {
    all n : Node, neighbors(n) <-> (neighbors(n) - {n})
}

pred connected_acyclic {
    all x, y : Node, connected(x, y) /\ acyclic(x, y)
}

pred connected {
    all x, y : Node, connected(x, y)
}

pred acyclic {
    all x, y : Node, acyclic(x, y)
}
```