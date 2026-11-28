sig Phone {
    requests: Phone,
    connects: lone Phone,
    forward: lone Phone
} {
    all p1, p2: Phone | p1 connects p2 => (
        p1.requests != none &&
        p2.forward = none &&
        some r: p1.requests | p2 in r.(forward*)
    )
    all p: Phone | #(p.^connects) <= 1
}