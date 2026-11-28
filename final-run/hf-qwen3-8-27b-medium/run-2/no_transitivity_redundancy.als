sig N { suivant: N }

fact acyclic {
    all n: N | n !in n.suivant.suivant*
}

fact no_redundant {
    all n1, n2: N | n2 in n1.suivant implies n2 !in n1.suivant.suivant.suivant*
}