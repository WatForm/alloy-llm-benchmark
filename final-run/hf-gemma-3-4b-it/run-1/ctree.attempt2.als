sig Color {
    Red
    Blue
}

sig Node {
    neighbors : set Node
    color : Color
}

property {
    all n : Node | n.color in Color
    all n : Node | n.neighbors.size >= 0
    all n : Node | n.neighbors.size <= 100
    all n : Node | n.neighbors.contains n == false
    all n : Node | all m : Node | n.neighbors.contains m ==> m.neighbors.contains n
}

key neighbors
key color