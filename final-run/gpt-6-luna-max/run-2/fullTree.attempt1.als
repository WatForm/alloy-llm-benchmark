sig Node {
    left: lone Node,
    right: lone Node
}

fact {
    no (iden & ^(left + right))
    and (all n: Node | lone (left.n + right.n))
    and (all n: Node | no (n.left & n.right))
    and (all n: Node |
        (no n.left and no n.right) or
        (one n.left and one n.right))
    and (all n: Node | #(n.*left) = #(n.*right))
}