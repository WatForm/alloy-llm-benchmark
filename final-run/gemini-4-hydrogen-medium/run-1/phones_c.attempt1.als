sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p1, p2: Phone | p1 -> p2 in connects implies (
        some p3: p1.requests | p2 in p3.*forward and no p2.forward
    )
    all p: Phone | lone connects.p
}