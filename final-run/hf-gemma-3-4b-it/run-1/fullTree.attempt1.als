sig Node {
    left : set Node
    right : set Node
}

property {
    all n : Node | (left n.left).size + left n.right.size <= 1
    all n : Node | (n.left).size <= 1 && (n.right).size <= 1
    all n : Node | (n.left).cardinality == (n.right).cardinality
    all n : Node | (n.left).pairwise != (n.right).pairwise
    all n : Node | (n.left).union(n.right) == {}
    all n : Node | (n.left).cardinality == (n.right).cardinality
}