abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  (neighbors = ~neighbors)
  and (all n: Node | not (n in n.neighbors))
  and (all n1, n2: Node | n2 in n1.*neighbors)
  and (no a, b: Node |
    (b in a.neighbors) and
    (b in a.^(neighbors - ((a -> b) + (b -> a)))))
}