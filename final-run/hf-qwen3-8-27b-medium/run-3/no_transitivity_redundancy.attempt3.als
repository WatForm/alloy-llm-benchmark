sig N {
    suivant: N
}

fact {
    all n: N | n !: n.suivant * suivant**
    no n: N | n.suivant & (n.suivant * suivant * suivant**)
}