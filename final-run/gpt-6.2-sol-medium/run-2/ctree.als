abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no (iden & neighbors)

  all n: Node | Node = n.*neighbors

  all a: Node, b: a.neighbors |
    b not in a.^(neighbors - (a -> b + b -> a))
}