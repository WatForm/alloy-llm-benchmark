sig Node {
    left: lone Node,
    right: lone Node
}

fact {
    /* left and right together form an acyclic relation */
    no n: Node | n in (left + right)^+

    /* each Node has at most one incoming left‑or‑right relation from other Nodes */
    all n: Node | #( { p: Node | p.left = n or p.right = n } ) <= 1

    /* every Node's left set is disjoint from its right set */
    all n: Node | n.left != n.right

    /* the left and right relations together form a forest of perfect binary trees */
    /* internal nodes must have both left and right children */
    all n: Node | (n.left != none or n.right != none) implies (n.left != none and n.right != none)

    /* for every Node, the number of Nodes reachable by zero or more left steps is equal to the number reachable by zero or more right steps */
    all n: Node | #(n.*left) = #(n.*right)
}