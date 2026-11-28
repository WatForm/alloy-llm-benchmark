sig Node {
  left: set Node,
  right: set Node
}

fact {
  all n: Node | lone n.left
  all n: Node | lone n.right
  no ^(left + right) & iden
  all n: Node | lone (left.n + right.n)
  all n: Node | no n.left & n.right
  all n: Node | (#n.left > 0 <=> #n.right > 0)
  all n: Node | #(n.*left) = #(n.*right)
}