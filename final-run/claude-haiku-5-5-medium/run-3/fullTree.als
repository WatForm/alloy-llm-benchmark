sig Node {
  left: lone Node,
  right: lone Node
}

fact NodeConstraints {
  all n: Node | n not in n.^(left+right)
  all n: Node | lone (left+right).n
  all n: Node | no n.left & n.right
  all n: Node | (some n.left) iff (some n.right)
  all n: Node | some n.left implies #n.left.*(left+right) = #n.right.*(left+right)
  all n: Node | #n.*left = #n.*right
}