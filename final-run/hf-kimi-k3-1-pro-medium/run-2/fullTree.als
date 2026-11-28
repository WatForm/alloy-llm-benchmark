sig Node {
  left, right: set Node
}

fact {
  all n: Node | lone n.left and lone n.right
}

fact {
  no n: Node | n in n.^(left + right)
}

fact {
  all n: Node | lone (left + right).n
}

fact {
  all n: Node | no n.left & n.right
}

fact {
  all n: Node |
    (one n.left and one n.right) or
    (no n.left and no n.right)
}

fact {
  all n: Node | #n.*left = #n.*right
}