abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  neighbors = ~neighbors
  no iden & neighbors
  all a, b: Node | b in a.*neighbors
  all s: set Node | some s implies some n: s | lone (n.neighbors & s)
}