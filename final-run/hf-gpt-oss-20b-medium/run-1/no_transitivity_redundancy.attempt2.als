sig "N" {
    "suivant": set "N"
}

fact acyclic {
    no a: "N" | a in a.(suivant^+)
}

fact uniqueReach {
    all a: "N" | a.(suivant^+) = a.suivant
}