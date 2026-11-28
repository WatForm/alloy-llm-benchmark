sig N { suivant: N }

fact {
    all n: N | n !in n.suivant+
}

fact {
    all n1: N | n1.suivant & n1.(suivant . suivant+) = none
}