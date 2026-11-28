sig Phone {
    requests: Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p1, p2: Phone |
        p1 connects p2 implies
            p1.requests != none &&
            p2 in p1.requests.forward* &&
            p2.forward = none
}

fact {
    all p2: Phone |
        #p2.^connects <= 1
}