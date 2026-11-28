```alloy
sig Color {
    value : set Color
}

sig Node {
    neighbors : set Node
    color : Color
}

pred neighbors_symmetric {
    n : Node
    for neighbor in n.neighbors {
        n.neighbors.contains(neighbor)
        neighbor.neighbors.contains(n)
    }
}

pred no_self_loop {
    n : Node
    n.neighbors.contains(n) == false
}

pred connected_acyclic {
    all n : Node
    reachable n
    no path n <- n
}

has property
    Color = ["Red", "Blue"]
and
    Node.neighbors.size >= 1
and
    Node.color.value in Color
and
    neighbors_symmetric
and
    no_self_loop
and
    connected_acyclic
```