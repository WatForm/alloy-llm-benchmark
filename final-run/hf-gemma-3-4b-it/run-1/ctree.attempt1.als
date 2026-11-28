sig Node {
    neighbors : set Node
    color : Color
}

color Color {
    Red
    Blue
}

property {
    all n : Node | n.neighbors.size >= 0
    all n : Node | n.neighbors.size <= 100
    all n : Node | n.color in Color
    all n : Node | n.neighbors.contains n == false
    all n : Node | all m : Node | n.neighbors.contains m ==> m.neighbors.contains n
    all n : Node | is_connected(n.neighbors)
    all n : Node | is_acyclic(n.neighbors)
}

key neighbors

key color

define is_connected(neighbors : set Node) : boolean {
    if neighbors.size == 0 then
        true
    else
        let graph := build_graph(neighbors)
        if graph.size == 1 then
            true
        else
            false
}

define is_acyclic(neighbors : set Node) : boolean {
    if neighbors.size == 0 then
        true
    else
        let graph := build_graph(neighbors)
        if is_directed_acyclic(graph) then
            true
        else
            false
}