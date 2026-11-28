sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forwards: lone Phone
}

fact {
    // Uniqueness of connects targets
    all p1, p2: Phone |
        (connects[p1] = connects[p2] && connects[p1] != none) implies p1 = p2

    // Validity of connects pairs
    all p, q: Phone |
        connects[p] = q implies (
            some r: requests[p] | q in r.forwards* && no forwards[q]
        )
}