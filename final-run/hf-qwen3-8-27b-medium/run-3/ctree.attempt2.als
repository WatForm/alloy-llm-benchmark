enum Color { Red, Blue }

sig Node {
    neighbors: Node,
    color: Color
}

fact {
    all n: Node | one n.color
    neighbors = neighbors'
    no neighbors & iden
    all a, b: Node | a = b or a in neighbors ** b
    #neighbors + 2 = 2 * #[Node]
}