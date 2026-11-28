```alloy
sig Phone {
    requests : set Phone
    connects : set Phone
    forward : set Phone
}

fact {
    all p : Phone | p.requests.size() >= 0
}

fact {
    all p : Phone | p.connects.size() <= 1
}

fact {
    all p : Phone | p.forward.size() <= 1
}

relation connects {
    auto : Phone, Phone
}

relation forward_to {
    auto : Phone, Phone
}

fact {
    all p : Phone | p.connects.size() <= 1
}

fact {
    all p : Phone | p.forward.size() <= 1
}
```