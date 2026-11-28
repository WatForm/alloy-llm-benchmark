sig Node {
    left: set Node,
    right: set Node
}

fact {
    // Every Node has at most one left-related Node
    all n: Node | #n.left <= 1

    // Every Node has at most one right-related Node
    all n: Node | #n.right <= 1

    // left and right together form an acyclic relation
    no n1, n2: Node | n1 in n1.left and n2 in n2.right

    // Each Node has at most one incoming left-or-right relation
    all n: Node | lone (n.left + n.right)

    // Every Node's left set is disjoint from its right set
    all n: Node | n.left & n.right = none

    // The number of Nodes reachable by left is equal to the number reachable by right
    all n: Node | #n.left.*left = #n.right.*right
}