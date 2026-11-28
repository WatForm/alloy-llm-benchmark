sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact NoMultiSource {
    all p1, p2, p3: Phone |
        (p2 in p1.connects && p2 in p3.connects) implies p1 = p3
}

fact ConnectsValid {
    all p1, p2: Phone |
        (p2 in p1.connects) implies
            some r: Phone |
                r in p1.requests and
                p2 in r.forward* and
                no p2.forward
}