abstract sig Color {}
sig Red extends Color {}
sig Blue extends Color {}
sig Node {}
sig neighbors: Node -> Node {}
sig color: Node -> one Color {}

fact {
    Color = Red + Blue
    one Red
    one Blue
    neighbors = ~neighbors
    neighbors & iden = none
    neighbors* = Node -> Node
    neighbors* & iden = iden
}