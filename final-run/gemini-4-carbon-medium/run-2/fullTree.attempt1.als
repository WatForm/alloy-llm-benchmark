sig Node {
    left: set Node,
    right: set Node
}

fact {
    all n: Node | lone n.left and lone n.right
    no iden & ^(left + right)
    all n: Node | lone ((left + right).n - n)
    all n: Node | no n.left & n.right
    all n: Node | some n.left iff some n.right
    all r: Node - Node.(left + right) |
        all l1, l2: r.*(left + right) |
            (no l1.(left + right) and no l2.(left + right)) implies
                #(l1.*(~(left + right))) = #(l2.*(~(left + right)))
    all n: Node | #(n.*left) = #(n.*right)
}