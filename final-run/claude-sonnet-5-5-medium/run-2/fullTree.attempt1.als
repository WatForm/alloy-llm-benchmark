sig Node {
    left: set Node,
    right: set Node
}

fact AtMostOneLeft {
    all n: Node | lone n.left
}

fact AtMostOneRight {
    all n: Node | lone n.right
}

fact Acyclic {
    no n: Node | n in n.^(left + right)
}

fact AtMostOneIncoming {
    all n: Node | lone m: Node | n in m.(left + right)
}

fact DisjointChildren {
    all n: Node | no (n.left & n.right)
}

fact PerfectBinaryTrees {
    all n: Node | (some n.left <=> some n.right)
}

fact EqualReach {
    all n: Node | #(n.*left) = #(n.*right)
}