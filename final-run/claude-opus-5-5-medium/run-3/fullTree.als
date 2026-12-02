sig Node {
  left: set Node,
  right: set Node
}

fact AtMostOneChildEachSide {
  all n: Node | lone n.left and lone n.right
}

fact Acyclic {
  no n: Node | n in n.^(left + right)
}

fact AtMostOneParent {
  all n: Node | lone (left + right).n
}

fact LeftRightDisjoint {
  all n: Node | no (n.left & n.right)
}

fact PerfectBinaryForest {
  all n: Node | (no n.left and no n.right) or (some n.left and some n.right)
  all n: Node | some n.left implies #(n.left.*(left + right)) = #(n.right.*(left + right))
}

fact EqualSpines {
  all n: Node | #(n.*left) = #(n.*right)
}