sig Node {
  left: lone Node,
  right: lone Node
}

fact {
  no iden & ^(left + right)
  all n: Node | lone {m: Node | n in m.(left + right)}
  all n: Node | no (n.left & n.right)
  all n: Node | (some n.left) <=> (some n.right)
  all n: Node | #(n.*left) = #(n.*right)
}