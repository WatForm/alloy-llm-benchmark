sig N {
    suivant: set N
}

fact acyclic {
    no a: N | a in a.(suivant^+)
}

fact uniqueReach {
    all a, b: N | a.(suivant) = b implies no a.(suivant^+) - a.(suivant) = b
}