enum Color { Red, Blue }

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    ~neighbors = neighbors
    no iden & neighbors
    all n1, n2: Node | n2 in n1.*neighbors
    #neighbors = 2 * (#Node - 1)
}