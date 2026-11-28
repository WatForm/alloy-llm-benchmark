sig N {
    suivant: set N
}

fact {
    // Acyclicity of "suivant"
    no (suivant.N)

    // No "N" can reach a "N" in one step of "suivant" and reach that same node in more than one step of "suivant"
    all n: N | lone next: N | next in n.suivant implies no next': N | next' in next.suivant
}