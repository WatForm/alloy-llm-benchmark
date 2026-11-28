sig Node {
  left: set Node,
  right: set Node
}

fact {
  all n: Node | lone n.left
  all n: Node | lone n.right
  no ^(left + right) & iden
  all n: Node | lone (left + right).n
  all n: Node | no n.left & n.right
  
  // This constraint defines the forest of perfect binary trees property.
  // In the context of the previous constraints, this implies nodes
  // are either leaves or have exactly one left and one right child.
  all n: Node | (some n.left or some n.right) implies (some n.left and some n.right)
  all n: Node | (some n.left and some n.right) implies (all sub: (n.left + n.right) | some sub.left and some sub.right) or (all sub: (n.left + n.right) | no sub.left and no sub.right)

  all n: Node | #{n.*left} = #{n.*right}
}