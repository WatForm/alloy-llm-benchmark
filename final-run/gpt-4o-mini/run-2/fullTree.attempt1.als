signature Node {
    left: set Node,
    right: set Node
}

fact NodeRelations {
    all n: Node | (one n.left) and (one n.right)
    all n: Node | no (n.left & n.right)
    all n: Node | no (n.left.left) and no (n.left.right) and no (n.right.left) and no (n.right.right)
}

fact IncomingRelations {
    all n: Node | (one n.left) + (one n.right) <= 1
}

fact AcyclicRelations {
    // The relations "left" and "right" should not create cycles
    no n: Node | n in n.left* or n in n.right*
}

fact ForestOfPerfectBinaryTrees {
    // Ensures that for every Node, the number of reachable Nodes
    // via left relations equals the number reachable via right relations
    all n: Node | #n.left* = #n.right*
}