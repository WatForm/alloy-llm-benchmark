sig N {
    suivant: N
}

fact {
    no n: N | n in n.suivant * suivant^*
    all n: N | no n.suivant & (n.suivant * suivant^* - n.suivant)
}