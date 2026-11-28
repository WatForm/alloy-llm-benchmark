sig Node {
    left: lone Node,
    right: lone Node
}

fact {
    // left and right together form an acyclic relation
    no n: Node | n in n.left or n in n.right

    // Each Node has at most one incoming left-or-right relation
    all n: Node | lone n.left + lone n.right

    // Every Node's left set is disjoint from its right set
    all n: Node | n.left != n.right

    // The number of Nodes reachable by left is equal to the number reachable by right
    all n: Node | #n.left.*left = #n.right.*right
}