sig Node {
  left: set Node,
  right: set Node
}

fact {
  no (iden & ^(left + right))

  all n: Node {
    lone n.left
    lone n.right
    lone (left + right).n
    no (n.left & n.right)
    (some n.left) iff (some n.right)
    #(n.*left) = #(n.*right)
  }
}