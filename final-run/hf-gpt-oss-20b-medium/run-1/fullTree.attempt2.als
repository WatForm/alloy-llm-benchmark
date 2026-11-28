sig Node {
    left: lone Node,
    right: lone Node
}

fact NodeFacts {
    all n: Node | #(left^-1[n] + right^-1[n]) <= 1
    all n: Node | n.left & n.right = none
    all n: Node | (n.left = none && n.right = none) or (n.left != none && n.right != none)
    acyclic[left + right]
    all n: Node | #(n.(left*)) = #(n.(right*))
}