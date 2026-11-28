sig Node {
  left: lone Node,
  right: lone Node
}

fact {
  // left and right together form an acyclic relation
  no n: Node | n in n.^(left + right)

  // each Node has at most one incoming left-or-right relation from other Nodes
  all n: Node | lone (left.n + right.n)

  // a Node's left set is disjoint from its right set
  all n: Node | no n.left & n.right

  // forest of perfect binary trees: each Node has either zero or two children,
  // and the two child subtrees have equal size
  all n: Node | some n.left iff some n.right
  all n: Node | some n.left implies #(n.left.*(left + right)) = #(n.right.*(left + right))

  // number of Nodes reachable by zero or more left steps equals
  // number reachable by zero or more right steps
  all n: Node | #(n.*left) = #(n.*right)
}