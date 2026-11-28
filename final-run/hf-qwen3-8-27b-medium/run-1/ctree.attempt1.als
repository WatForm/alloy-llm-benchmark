sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {}

neighbors: Node -> set Node
color: Node -> one Color

fact colorExact: Color = Red + Blue

fact symmetric: neighbors = neighbors.

fact noSelf: neighbors & iden = none

fact connected: all n1, n2: Node | n2 in n1.**neighbors

fact acyclic: neighbors^+ & iden = none