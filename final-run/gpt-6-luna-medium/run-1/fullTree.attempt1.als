sig Node {
  left, right: lone Node
}

fact {
  no (iden & ^(left + right))

  all n: Node | lone n.~(left + right)

  all n: Node | no (n.left & n.right)

  all n: Node | (some n.left) iff (some n.right)

  all l1, l2: Node |
    ((no l1.left and no l1.right and no l2.left and no l2.right)
      and some (l1.*~(left + right) & l2.*~(left + right)))
    implies
    #(l1.*~(left + right)) = #(l2.*~(left + right))

  all n: Node | #(n.*left) = #(n.*right)
}