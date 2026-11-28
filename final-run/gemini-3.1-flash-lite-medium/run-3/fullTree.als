sig Node {
	left: set Node,
	right: set Node
}

fact {
	all n: Node | lone n.left
	all n: Node | lone n.right
}

fact {
	no iden & ^(left + right)
}

fact {
	all n: Node | lone (left.n + right.n)
}

fact {
	all n: Node | no (n.left & n.right)
}

fact {
	all n: Node | #{x: Node | x in n.*left} = #{y: Node | y in n.*right}
}