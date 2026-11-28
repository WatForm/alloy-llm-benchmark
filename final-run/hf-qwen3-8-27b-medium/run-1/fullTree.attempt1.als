sig Node {
    left: Node,
    right: Node
}

assert atMostOneChild {
    all n: Node | #n.left <= 1 && #n.right <= 1
}

assert acyclic {
    all x: Node | x !in x.(left + right) . (left + right) ^ *
}

assert atMostOneParent {
    all n: Node | #n.^left + #n.^right <= 1
}

assert disjointLeftRight {
    no left & right
}

assert perfectBinary {
    all n: Node | (n.left = none) iff (n.right = none)
}

assert equalReachableCount {
    all n: Node | #n.(left ^ *) = #n.(right ^ *)
}