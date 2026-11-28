sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact connectsDef {
    connects = { a, b: Phone | a.requests != none && b in a.requests.forward* && b.forward = none }
}

fact connectsTarget {
    one connects Phone
}