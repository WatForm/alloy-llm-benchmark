sig Node {
    left: Node
    right: Node
}

fact {
    all n: Node | #(n.left) <= 1 && #(n.right) <= 1

    all n: Node | n !in n.(left + right)+

    all n: Node | #(n.((left + right)^)) <= 1

    all n: Node | n.left & n.right = none

    all n: Node | (n.left = none && n.right = none) || (n.left != none && n.right != none)

    all l1, l2: Node |
        (l1.left = none && l1.right = none && l2.left = none && l2.right = none) =>
        (l1 in l2.(left + right)* || l2 in l1.(left + right)*) =>
        #(l1.((left + right)^)+) = #(l2.((left + right)^)+)

    all n: Node | #(n.left*) = #(n.right*)
}