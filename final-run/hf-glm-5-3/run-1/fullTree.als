sig Node {
  left, right: lone Node
}

fact Acyclic {
  all n: Node | n not in n.*(left + right)
}

fact AtMostOneParent {
  all n: Node | lone n.~(left + right)
}

fact DisjointChildren {
  all n: Node | no n.left & n.right
}

fact PerfectBinaryForest {
  all n: Node |
    (no n.left and no n.right) or (one n.left and one n.right)
}

fact EqualReachableCounts {
  all n: Node | #{n.*left} = #{n.*right}
}