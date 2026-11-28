sig N {
  suivant: set N
}

fact {
  all n: N | n not in n.^suivant
}

fact {
  no n: N | n in n.^suivant
}

fact {
  all n: N | no m: N | m in n.suivant and m in n.suivant.^suivant
}