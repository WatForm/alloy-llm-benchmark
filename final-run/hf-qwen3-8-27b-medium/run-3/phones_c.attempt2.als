sig Phone {
    requests: Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    all p1, p2: Phone | p1 connects p2 => (
        p1.requests != none &&
        p2.forward = none &&
        p2 in p1.requests.forward*
    )
    all p2: Phone | #(connects.@{p2}) <= 1
}