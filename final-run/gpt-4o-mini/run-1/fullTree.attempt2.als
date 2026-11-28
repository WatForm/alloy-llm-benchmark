sig Node {
    left: lone Node,
    right: lone Node
}

fact {
    // left and right together form an acyclic relation
    no n1, n2: Node | n1.left = n2 or n1.right = n2

    // Each Node has at most one incoming left-or-right relation from other Nodes
    all n: Node | lone n': Node | n' in n.left or n' in n.right

    // Every Node's left set is disjoint from its right set
    all n: Node | n.left != n.right

    // Equal number of reachable Nodes by left and right steps
    all n: Node | #n.*left = #n.*right
}