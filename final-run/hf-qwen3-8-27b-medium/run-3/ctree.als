enum Color { Red, Blue }

sig Node {
    neighbors: Node,
    color: one Color
}

fact {
    neighbors = neighbors'
    no neighbors & iden
    all a, b: Node | a in b + neighbors ** b
    #neighbors = 2 * (#Node - 1)
}