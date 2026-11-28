sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p, q: Phone | p -> q in connects => (some p.requests and q in p.requests.*forward and no q.forward)
    ~connects in Phone -> lone Phone
}