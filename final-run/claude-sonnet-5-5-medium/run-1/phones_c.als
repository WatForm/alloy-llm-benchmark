sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact ConnectsDefinition {
    all p, q: Phone | p->q in connects iff
        (some r: p.requests | q in r.*forward and no q.forward)
}

fact InjectiveConnects {
    all q: Phone | lone connects.q
}