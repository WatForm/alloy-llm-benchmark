sig N {}

sig suivant: N -> N {}

fact {
    all n: N | n !in n.suivant*
}

fact {
    all n1, n2: N | n2 in n1.suivant implies n2 !in n1.(suivant* - suivant)
}