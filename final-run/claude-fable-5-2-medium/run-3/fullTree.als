sig Node {
  left: set Node,
  right: set Node
}

// For every Node, at most one left-related Node and at most one right-related Node
fact AtMostOneChildPerSide {
  all n: Node | lone n.left and lone n.right
}

// left and right together form an acyclic relation
fact Acyclic {
  no n: Node | n in n.^(left + right)
}

// Each Node has at most one incoming left-or-right relation
fact AtMostOneParent {
  all n: Node | lone (left + right).n
}

// Every Node's left set is disjoint from its right set
fact LeftRightDisjoint {
  all n: Node | no n.left & n.right
}

// The left and right relations together form a forest of perfect binary trees:
// together with the facts above, this holds because, for every Node, the number of
// Nodes reachable by zero or more left steps equals the number reachable by
// zero or more right steps
fact PerfectBinaryTrees {
  all n: Node | #(n.*left) = #(n.*right)
}