sig Node {
    left: lone Node,
    right: lone Node
}

fact {
    // left and right together form an acyclic relation
    no ^(left + right) & iden

    // Each Node has at most one incoming left-or-right relation from other Nodes
    all n: Node | lone (n.~left + n.~right)

    // Every Node's left set is disjoint from its right set
    all n: Node | no n.left & n.right

    // The left and right relations together form a forest of perfect binary trees
    all n: Node | (some n.left) iff (some n.right)

    // For every Node, the number of Nodes reachable by zero or more left steps
    // equals the number reachable by zero or more right steps
    all n: Node | #(n.*left) = #(n.*right)
}