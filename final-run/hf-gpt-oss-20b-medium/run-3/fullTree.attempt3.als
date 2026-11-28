sig Node {
    left, right: lone Node
}

fact acyclic {
    all n: Node | n not in n.*(left + right)
}

fact uniqueParent {
    all n: Node |
        no p, q: Node |
            p != q &&
            (n in p.left + p.right) &&
            (n in q.left + q.right)
}

fact disjointChildren {
    all n: Node | (n.left & n.right = none)
}

fact perfectForest {
    all n: Node |
        (n.left = none && n.right = none) or
        (n.left != none && n.right != none)
}

fact cardinalityEqual {
    all n: Node | #(n.*left) = #(n.*right)
}