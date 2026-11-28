sig N {}

sig R {
    suivant: set N
}

fact {
    // Acyclic relation
    all n: N | n.suivant.*N != n

    // No N can reach itself in one step and in more than one step
    all n: N | no n.suivant & n.suivant.*N
}