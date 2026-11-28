sig N {}

fact {
    // Relation "suivant" is a set from "N" to "N"
    suivant: N -> set N

    // Acyclicity of "suivant"
    no (suivant[N])

    // No "N" can reach a "N" in one step of "suivant" and reach that same node in more than one step of "suivant"
    all n: N | lone next: N | next in suivant[n] implies no next' : N | next' in suivant[next]
}