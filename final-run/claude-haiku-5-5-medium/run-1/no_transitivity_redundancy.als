sig N {
  suivant: set N
}

fact suivantAcyclicOverN {
  no n: N | n in n.^suivant
}

fact suivantAcyclic {
  no n: N | n in n.^suivant
}

fact noNodeReachedInOneAndMoreSteps {
  no suivant & (suivant.^suivant)
}