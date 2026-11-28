abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no (iden & neighbors)

  all n: Node | Node in n.*neighbors

  all a, b: Node |
    b in a.neighbors implies
      b not in a.^(neighbors - (a -> b) - (b -> a))
}