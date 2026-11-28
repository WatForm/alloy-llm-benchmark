sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forwards: lone Phone
}

fact UniqueConnectTargets {
    all p1, p2: Phone |
        (p1.connects = p2.connects and p1.connects != none) implies p1 = p2
}

fact ValidConnects {
    all p: Phone |
        p.connects != none implies (
            some r: p.requests |
                (p.connects in r.forwards*) and
                (p.connects.forwards = none)
        )
}