sig N {}

sig N {
    suivant: set N
}

fact {
    // Acyclic relation
    all n: N | n suivant.*N = N => n !in n.suivant

    // No N can reach itself in one step and in more than one step
    all n: N | no n.suivant & n.suivant.*N
}