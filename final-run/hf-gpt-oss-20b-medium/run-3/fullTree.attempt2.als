sig Node {
    left, right: lone Node
}

fact acyclic {
    no n: Node | n in n.*(left + right) - n
}

fact uniqueParent {
    no n: Node |
        some m1, m2: Node |
            m1 != m2 &&
            (m1.left = n || m1.right = n) &&
            (m2.left = n || m2.right = n)
}

fact disjointChildren {
    all n: Node |
        (n.left != none && n.right != none) implies n.left != n.right
}

fact perfectForest {
    all n: Node |
        (n.left = none && n.right = none) || (n.left != none && n.right != none)
}

fact cardinalityEqual {
    all n: Node |
        #(n.*left) == #(n.*right)
}