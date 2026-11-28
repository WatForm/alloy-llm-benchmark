sig N {}

sig N {
    suivant: set N
}

fact {
    // "suivant" is acyclic over "N"
    no N.suivant.*suivant 
    
    // No "N" can reach a "N" in one step of "suivant"
    all n1, n2: N | n1.suivant.n2 implies no n1.suivant.*suivant.n2
}