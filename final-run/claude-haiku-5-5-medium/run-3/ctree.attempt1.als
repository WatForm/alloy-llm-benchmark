```alloy
abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact Symmetric {
  neighbors = ~neighbors
}

fact NoSelfNeighbors {
  all n: Node | n not in n.neighbors
}

fact Connected {
  all n, m: Node | n = m or m in n.^neighbors
}

fact Acyclic {
  all n, m: Node | m in n.neighbors implies
    m not in n.^(neighbors - (n->m + m->n))
}
```