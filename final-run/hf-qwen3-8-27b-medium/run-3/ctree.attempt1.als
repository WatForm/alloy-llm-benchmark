enum Color { Red, Blue }

sig Node {
    neighbors: Node
    color: one Color
}

fact {
    neighbors = neighbors'
    no neighbors & iden
    all a, b: Node | a = b or a in neighbors ** b
    2 * #[Node] = #neighbors + 2
}