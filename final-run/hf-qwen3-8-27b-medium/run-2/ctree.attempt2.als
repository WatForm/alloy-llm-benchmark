abstract sig Color {}
sig Red extends Color {}
sig Blue extends Color {}
sig Node { neighbors: Node, color: one Color }

fact {
    Color = Red + Blue
    one Red
    one Blue
    neighbors = ~neighbors
    neighbors & iden = none
    neighbors* = Node -> Node
    #neighbors = 2 * (#Node - 1)
}