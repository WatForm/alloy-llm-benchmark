sig N {
  suivant: set N
}

fact {
  no n: N | n in n.^suivant
  no n: N | n in n.^suivant
  no (suivant & ^suivant)
}