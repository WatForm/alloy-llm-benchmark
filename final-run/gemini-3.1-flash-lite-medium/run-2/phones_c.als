sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p: Phone, t: p.connects | some r: p.requests | (t in r.*forward) and (no t.forward)
    all t: Phone | lone connects.t
}