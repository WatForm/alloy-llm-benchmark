sig Node {
  left: set Node,
  right: set Node
}

fact {
  all n: Node | lone n.left and lone n.right
  no ^(left + right) & iden
  all n: Node | lone n.~(left + right)
  all n: Node | no (n.left & n.right)
  all n: Node | some n.left iff some n.right
  all n: Node | #(n.*left) = #(n.*right)
}