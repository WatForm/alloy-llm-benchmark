sig Node {
  left: set Node,
  right: set Node
}

// at most one left-related Node and at most one right-related Node
fact AtMostOneChildPerSide {
  all n: Node | lone n.left and lone n.right
}

// left and right together form an acyclic relation
fact Acyclic {
  no n: Node | n in n.^(left + right)
}

// each Node has at most one incoming left-or-right relation
fact AtMostOneParent {
  all n: Node | lone (left + right).n
}

// every Node's left set is disjoint from its right set
fact DisjointChildren {
  all n: Node | no n.left & n.right
}

// left and right together form a forest of perfect binary trees:
// together with the facts above, this is enforced by requiring that,
// for every Node, the number of Nodes reachable by zero or more left steps
// equals the number of Nodes reachable by zero or more right steps
fact PerfectBinaryTrees {
  all n: Node | #(n.*left) = #(n.*right)
}