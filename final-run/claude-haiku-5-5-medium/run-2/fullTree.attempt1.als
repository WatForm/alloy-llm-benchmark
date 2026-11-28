```alloy
sig Node {
  left: lone Node,
  right: lone Node
}

fact NodeStructure {
  // Acyclic relation formed by left and right together
  no n: Node | n in n.^(left + right)

  // At most one incoming left-or-right relation from other Nodes
  all n: Node | lone (left + right).n

  // left and right sets are disjoint for each Node
  all n: Node | no n.left & n.right

  // Perfect binary trees: each internal node has both children
  all n: Node | some n.left iff some n.right

  // Perfect binary trees: all leaves in the same tree are at the same depth
  all x, y: Node |
    (no x.left and no x.right and no y.left and no y.right and
     some r: Node | no r.~(left + right) and
       x in r.*(left + right) and y in r.*(left + right))
    implies #(x.^~(left + right)) = #(y.^~(left + right))

  // Number of nodes reachable by left steps equals number reachable by right steps
  all n: Node | #(n.*left) = #(n.*right)
}
```