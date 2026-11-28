sig Node {
  left: lone Node,
  right: lone Node
}

fact {
  no iden & ^(left + right)
  all n: Node | lone n.~(left + right)
  all n: Node | no n.left & n.right
  all n: Node | (some n.left) iff (some n.right)
  all n: Node | #(n.*left) = #(n.*right)
}