abstract sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    neighbors = ~neighbors
    no iden & neighbors
    all n, m: Node | m in n.^neighbors
    no n: Node | n in n.^neighbors
}