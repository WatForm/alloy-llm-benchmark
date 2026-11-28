abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    neighbors = ~neighbors
    no iden & neighbors
    all x, y: Node | y in x.*neighbors
    all x: Node, y: x.neighbors | y not in x.^(neighbors - (x -> y + y -> x))
}