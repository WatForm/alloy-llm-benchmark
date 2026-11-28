sig Node {
  left, right: set Node
}

fact {
  all n: Node {
    lone n.left
    lone n.right
    lone (left.n + right.n)
    no n.left & n.right
    no ^(left + right) & iden
    #(n.*left) = #(n.*right)
  }
}

fact {
  all n: Node | (no n.left and no n.right) or (one n.left and one n.right)
}