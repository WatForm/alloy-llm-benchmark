sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact ConnectsDef {
    all p, q: Phone | p->q in connects implies
        some r: p.requests | q in r.*forward and no q.forward
}

fact NoSharedTarget {
    all q: Phone | lone connects.q
}