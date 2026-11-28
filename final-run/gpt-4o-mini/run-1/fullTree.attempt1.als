sig Node {
    left: set Node,
    right: set Node
}

fact {
    // At most one left-related Node
    all n: Node | lone n.left
    
    // At most one right-related Node
    all n: Node | lone n.right

    // left and right together form an acyclic relation
    no n1, n2: Node | n1.left in n2.left or n1.left in n2.right or n1.right in n2.left or n1.right in n2.right

    // Each Node has at most one incoming left-or-right relation from other Nodes
    all n: Node | lone n: Node | n in n'.left or n in n'.right

    // Every Node's left set is disjoint from its right set
    all n: Node | n.left ∩ n.right = {}

    // left and right relations together form a forest of perfect binary trees
    all n: Node | #n.left = #n.right

    // Equal number of reachable Nodes by left and right steps
    all n: Node | #n.*left = #n.*right
}