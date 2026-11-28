sig Node {
  left, right: set Node
}

fact {
  all n: Node | lone n.left and lone n.right
  no iden & ^(left + right)
  all n: Node | lone ((left + right).n)
  all n: Node | no n.left & n.right
  all n: Node |
    #(n.left.*(left + right)) = #(n.right.*(left + right))
  all n: Node | #(n.*left) = #(n.*right)
}