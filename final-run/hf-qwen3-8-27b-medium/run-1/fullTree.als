sig Node {
    left: Node,
    right: Node
}

assert atMostOneChild {
    all n: Node | #n.left <= 1 && #n.right <= 1
}

assert acyclic {
    no n: Node | n in n.((left + right)*)
}

assert atMostOneParent {
    all n: Node | #n.~(left + right) <= 1
}

assert disjointLeftRight {
    no left & right
}

assert perfectBinary {
    all n: Node | (n.left = none) iff (n.right = none)
}

assert equalReachableCount {
    all n: Node | #n.(left* + iden) = #n.(right* + iden)
}