sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact NoMultiSource {
    all t, p1, p2: Phone |
        (t = p1.connects && t = p2.connects) implies p1 = p2
}

fact ConnectsValid {
    all p1, p2: Phone |
        (p2 in p1.connects) implies
            (some r: Phone | r in p1.requests && p2 in r.forward* && no p2.forward)
}