sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    (all p, q: Phone |
        q in p.connects implies
            (some r: Phone |
                r in p.requests and
                q in r.*forward and
                no q.forward))
    and
    (all disj p1, p2: Phone |
        no (p1.connects & p2.connects))
}