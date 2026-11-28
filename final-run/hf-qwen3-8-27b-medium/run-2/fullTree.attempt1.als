sig Node {
  left: Node,
  right: Node
}

fact {
  all n: Node | #n.left <= 1 && #n.right <= 1
}

fact {
  all n: Node | n !in n.(left + right)+
}

fact {
  all n: Node | #n.~(left + right) <= 1
}

fact {
  all n: Node | n.left & n.right = none
}

fact {
  all n: Node | (n.left = none && n.right = none) || (n.left != none && n.right != none)
}

fact {
  all l1, l2: Node |
    l1.left = none && l1.right = none &&
    l2.left = none && l2.right = none &&
    l1.((~left + ~right)^*) & l2.((~left + ~right)^*) != none =>
    #(l1.((~left + ~right)^*)) = #(l2.((~left + ~right)^*))
}

fact {
  all n: Node | #n.(left^*) = #n.(right^*)
}