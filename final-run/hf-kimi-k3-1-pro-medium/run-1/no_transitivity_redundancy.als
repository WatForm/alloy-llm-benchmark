sig N {
    suivant: set N
}

fact {
    no n: N | n in n.^suivant
}

fact {
    all n, m: N |
        n->m in suivant implies n->m not in (^suivant - suivant)
}