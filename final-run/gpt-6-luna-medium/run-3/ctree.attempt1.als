abstract sig Color {}

one sig Red, Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact GraphProperties {
  neighbors = ~neighbors
  no iden & neighbors
  no iden & ^neighbors
  all n: Node | Node in n.*neighbors
}