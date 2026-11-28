sig Node {
  left: set Node,
  right: set Node
}

fact NodeProperties {
  all n: Node | lone n.left and lone n.right
  no iden & ^(left + right)
  all n: Node | lone n.~(left + right)
  all n: Node | no (n.left & n.right)
  all n: Node |
    (no n.left and no n.right) or
    (one n.left and one n.right)
  all n: Node | #(n.*left) = #(n.*right)
}