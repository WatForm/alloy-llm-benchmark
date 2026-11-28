sig N {
  suivant: set N
}

fact acyclicOverN {
  all n: N | n not in n.^suivant
}

fact acyclic {
  no iden & ^suivant
}

fact noOneStepAndMultiStep {
  all n: N | no suivant[n] & n.(suivant.^suivant)
}