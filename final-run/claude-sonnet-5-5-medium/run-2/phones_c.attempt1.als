sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact ConnectsDefinition {
    all p, q: Phone | p->q in connects iff
        (some r: Phone | p->r in requests and (q = r or q in r.^forward) and no q.forward)
}

fact ConnectsInjective {
    all q: Phone | lone connects.q
}