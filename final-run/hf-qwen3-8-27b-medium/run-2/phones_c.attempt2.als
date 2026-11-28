sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact connectsDef {
    connects = { a, b: Phone | a.requests != none and b in a.requests.forward* and b.forward = none }
}

fact connectsTarget {
    all b: Phone | one b.^connects
}