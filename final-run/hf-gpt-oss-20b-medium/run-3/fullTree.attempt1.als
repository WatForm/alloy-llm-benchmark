sig Node {
    left, right: lone Node
}

fact acyclic {
    no n: Node | n in n.+(left+right)
}

fact uniqueParent {
    no n: Node |
        some m1, m2: Node |
            m1 != m2 &&
            (n in m1.left + m1.right) &&
            (n in m2.left + m2.right)
}

fact disjointChildren {
    all n: Node |
        (n.left != none && n.right != none) implies n.left != n.right
}

fact perfectBinary {
    all n: Node |
        (n.left = none && n.right = none) or
        (n.left != none && n.right != none)
}

fact cardinalityEqual {
    all n: Node |
        card n.*left == card n.*right
}