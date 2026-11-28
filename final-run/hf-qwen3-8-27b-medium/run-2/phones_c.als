sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact connectsDef {
    all a: Phone, b: Phone |
        a connects b implies a.requests != none and b in a.requests.forward* and b.forward = none
}

fact connectsTarget {
    all b: Phone | #b.^connects <= 1
}