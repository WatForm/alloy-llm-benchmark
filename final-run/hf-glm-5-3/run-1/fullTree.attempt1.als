```
sig Node {
  left, right: lone Node
}

fact Acyclic {
  acyclic[left + right]
}

fact AtMostOneParent {
  all n: Node | lone n.~(left + right)
}

fact DisjointChildren {
  all n: Node | no n.left & n.right
}

fact EqualReachableCounts {
  all n: Node | #{n.*left} = #{n.*right}
}
```