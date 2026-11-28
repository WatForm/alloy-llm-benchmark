```alloy
open util/ordering[Node]

sig Color {}

one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact colorConstraint {
  Color = Red + Blue
}

fact graphConstraints {
  -- neighbors is symmetric
  neighbors = ~neighbors
  -- no node is its own neighbor
  all n: Node | n not in n.neighbors
  -- connected and acyclic (tree structure):
  -- every node except the first has exactly one neighbor
  -- that precedes it in the ordering
  all n: Node - first | one n.neighbors & prevs[n]
}
```