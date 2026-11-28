sig Color {}
one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {
    neighbors: set Node;
    color: one Color
}

fact colorExact: Color = Red + Blue
fact symmetric: all a, b: Node | a in b.neighbors iff b in a.neighbors
fact noSelf: neighbors & iden = none
fact connected: all n1, n2: Node | n2 in n1.**neighbors
fact acyclic: neighbors^+ & iden = none