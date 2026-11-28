sig N {
  suivant: set N
}

fact {
  no iden & ^suivant
}

fact {
  all n1, n2: N | not (n1 -> n2 in suivant and n1 -> n2 in (^suivant - suivant))
}