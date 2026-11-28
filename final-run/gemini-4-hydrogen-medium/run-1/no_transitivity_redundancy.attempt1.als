sig N {
    suivant : set N
}

fact {
    all n : N | n not in n.^suivant
    no ^suivant & iden
    no n1, n2 : N | n2 in n1.suivant and n2 in n1.suivant.^suivant
}