abstract sig Color {}
sig Red extends Color {}
sig Blue extends Color {}
sig Node { neighbors: Node, color: one Color }

fact {
    Color = Red + Blue
    neighbors = ~neighbors
    neighbors & iden = none
    neighbors* = Node -> Node
    neighbors^ & iden = none
}