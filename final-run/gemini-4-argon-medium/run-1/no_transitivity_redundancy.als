sig N {
    suivant: set N
}

fact {
    all n: N | n not in n.^suivant
    no iden & ^suivant
    no suivant & (^suivant . suivant)
}