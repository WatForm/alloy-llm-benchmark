sig Node {
  left, right: set Node
}

fact {
  all n: Node | {
    lone n.left
    lone n.right
    n not in n.^(left + right)
    lone (left + right).n
    no (n.left & n.right)
    (some n.left) iff (some n.right)
    #(n.*left) = #(n.*right)
  }
}