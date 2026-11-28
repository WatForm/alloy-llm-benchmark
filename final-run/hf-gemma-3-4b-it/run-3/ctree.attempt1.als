sig Node {
    neighbors : set Node
    color : Color
}

color Color {
    Red, Blue
}

var prop Node {
    requires neighbors != neighbors
    requires !neighbor(node, node)
}

var prop Node {
    connectivity : bool
    acyclic : bool
}

run connectivity on Node
run acyclic on Node