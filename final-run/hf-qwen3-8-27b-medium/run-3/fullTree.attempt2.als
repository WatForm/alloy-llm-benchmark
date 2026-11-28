sig Node {}

sig left, right: Node -> Node {}

fact {
    all n: Node | #(n.left) <= 1 && #(n.right) <= 1

    all n: Node | n !in n.(left + right)+

    all n: Node | #(n.(left + right)^) <= 1

    all n: Node | n.left & n.right = none

    all n: Node | (n.left = none && n.right = none) || (n.left != none && n.right != none)

    all n: Node | #(n.left*) = #(n.right*)
}