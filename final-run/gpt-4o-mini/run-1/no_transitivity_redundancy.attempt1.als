sig N {}

sig N {
    suivant: set N
}

fact {
    no (N.suivant) // Acyclicity of "suivant" over "N"
    
    // No "N" can reach a "N" in one step and reach that same node in more than one step of "suivant"
    all n: N | lone next: N | next in n.suivant implies no n.suivant.suivant
}