sig N {
  suivant: set N
}

fact {
  no ((^suivant) & iden)
}

fact {
  no (suivant & (suivant . (^suivant)))
}