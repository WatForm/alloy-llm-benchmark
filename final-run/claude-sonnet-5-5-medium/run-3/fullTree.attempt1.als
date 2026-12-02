sig Node {
  left: set Node,
  right: set Node
}

fact AtMostOneLeftRight {
  all n: Node | lone n.left and lone n.right
}

fact Acyclic {
  no n: Node | n in n.^(left + right)
}

fact AtMostOneIncoming {
  all n: Node | lone (left + right).n
}

fact Disjoint {
  all n: Node | no (n.left & n.right)
}

fact PerfectBinaryForest {
  all n: Node | (some n.left iff some n.right)
}

fact EqualReach {
  all n: Node | #(n.*left) = #(n.*right)
}