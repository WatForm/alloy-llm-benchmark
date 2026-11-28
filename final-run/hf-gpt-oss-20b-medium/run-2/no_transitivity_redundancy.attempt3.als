module NModel

sig N {
    suivant: set N
}

fact acyclic {
    no n: N | n in n.suivant+
}

fact noLongPaths {
    no a, b: N | b in a.suivant && b in (a.suivant+ - a.suivant)
}