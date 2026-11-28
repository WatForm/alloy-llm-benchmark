sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p1, p2: Phone | p1 in p2.requests implies p2 in p1.requests
    all p: Phone | no p.connects.target > p
    all p1, p2: Phone | (p1 in p2.requests and p2 in p.requests) implies p1.forward in Phone
    all p1, p2: Phone | p1.connects = p2 implies no p2.connects.target > p1
}