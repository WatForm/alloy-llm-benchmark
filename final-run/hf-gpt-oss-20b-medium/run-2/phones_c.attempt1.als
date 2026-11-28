sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact NoMultiSources {
    all t: Phone | all p1, p2: Phone |
        (t in p1.connects && t in p2.connects) => p1 = p2
}

fact ConnectsValid {
    all p1, p2: Phone |
        (p2 in p1.connects) =>
            some r: Phone |
                r in p1.requests &&
                p2 in (forward.*)[r] &&
                no p2.forward
}