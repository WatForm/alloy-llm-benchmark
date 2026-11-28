sig Node {
    left: lone Node,
    right: lone Node
}

fact NodeFacts {
    /* at most one parent via left or right */
    all n: Node | #(left^-1[n]) + #(right^-1[n]) <= 1
    
    /* acyclic relation */
    acyclic[left + right]
    
    /* left and right disjoint */
    all n: Node | n.left & n.right = none
    
    /* each node either has no children or has both children */
    all n: Node | (n.left = none) <=> (n.right = none)
    
    /* reachable nodes via left and right paths have equal size */
    all n: Node | #(n.(left*)) = #(n.(right*"))
}