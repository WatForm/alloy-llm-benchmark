sig Node {
    left : set Node
    right : set Node
}

property out argment(n : Node) {
    n.left.size() <= 1
    n.right.size() <= 1
    n.left.intersect(n.right) = empty
    n.left.size() == n.right.size()
}