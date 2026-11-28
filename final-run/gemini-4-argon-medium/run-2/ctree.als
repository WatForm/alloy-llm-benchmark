abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
	neighbors: set Node,
	color: one Color
}

fact {
	neighbors = ~neighbors
	no neighbors & iden
	all n1, n2: Node | n1 != n2 implies n1 in n2.^neighbors
	#neighbors = mul[2, minus[#Node, 1]] or #Node = 0
}