sig N {
  suivant: set N
}

fact {
  acyclic[suivant]
}

fact {
  no n1, n2: N | n2 in n1.suivant and n2 in n1.suivant.^suivant
}