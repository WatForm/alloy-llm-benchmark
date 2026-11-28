sig Node {
  left: set Node,
  right: set Node
}

fact {
  all n: Node {
    lone n.left
    lone n.right
    no n.left & n.right
    lone (left + right).n
    n not in n.^(left + right)
    (some n.left or some n.right) implies (one n.left and one n.right)
    #n.*left = #n.*right
  }
}