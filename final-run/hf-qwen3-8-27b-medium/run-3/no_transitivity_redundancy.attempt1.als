sig N {
    suivant: N
}

fact {
    all n: N | n !: n.suivant^
    no suivant & suivant.**
}