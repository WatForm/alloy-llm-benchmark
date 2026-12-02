module model

sig N {
  suivant: set N
}

fact SuivantAcyclicOverN {
  no n: N | n in n.^suivant
}

fact SuivantAcyclic {
  no n: N | n in n.^suivant
}

fact NoShortcutReach {
  all n, m: N | m in n.suivant implies m not in n.suivant.^suivant
}