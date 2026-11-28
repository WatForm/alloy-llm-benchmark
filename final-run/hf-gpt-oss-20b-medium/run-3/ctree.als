sig Color {}

one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node
    color: one Color
}

fact colors { Color = Red + Blue }

fact {
    all n, m: Node | n in m.neighbors implies m in n.neighbors
    all n: Node | n !in n.neighbors
    all n, m: Node | m in n.*neighbors
    all n: Node | n !in n.+neighbors
}