sig N {
  suivant : set N
}

fact acyclic {
  all n : N | n not in n.^suivant
}

fact no_shortcut {
  no n, m : N |
    (m in n.suivant) and
    (m in n.suivant.^suivant)
}