sig Node {
  left, right: lone Node
}

fact {
  all n: Node | {
    n not in n.^(left + right)
    lone n.~(left + right)
    no (n.left & n.right)
    (some n.left) iff (some n.right)
    #(n.*left) = #(n.*right)
  }
}