```alloy
sig Color {
    value : String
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

const Color = ["Red", "Blue"]

run {
    g = Node(neighbors=(), color=Color[0]);
    g.neighbors.add(Node(neighbors=(), color=Color[0]));
    g.neighbors.add(Node(neighbors=(), color=Color[1]));
}
```