signature Node {
    left: set Node,
    right: set Node
}

fact NodeRelations {
    all n: Node | (one n.left) and (one n.right) 
    all n: Node | no (n.left & n.right)
}

fact IncomingRelations {
    all n: Node | (one n.left) + (one n.right) <= 1
}

fact AcyclicRelations {
    no n: Node | n in n.left* or n in n.right*
}

fact ForestOfPerfectBinaryTrees {
    all n: Node | #n.left* = #n.right*
}