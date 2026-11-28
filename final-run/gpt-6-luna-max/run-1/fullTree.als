sig Node {
  left, right: lone Node
}

fact {
  no n: Node | n in n.^(left + right)
  all n: Node | lone n.~(left + right)
  all n: Node | no (n.left & n.right)
  all n: Node | #(n.*left) = #(n.*right)
}