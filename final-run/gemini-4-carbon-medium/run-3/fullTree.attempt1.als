sig Node {
    left: set Node,
    right: set Node
}

fact {
    all n: Node | lone n.left and lone n.right
}

fact {
    no n: Node | n in n.^(left + right)
}

fact {
    all n: Node | lone ((left + right).n - n)
}

fact {
    all n: Node | no n.left & n.right
}

fact {
    all n: Node | some n.left iff some n.right
    all n: Node | all l1, l2: n.*(left + right) |
        (no l1.(left + right) and no l2.(left + right)) implies
            #(l1.*(~(left + right))) = #(l2.*(~(left + right)))
}

fact {
    all n: Node | #(n.*left) = #(n.*right)
}