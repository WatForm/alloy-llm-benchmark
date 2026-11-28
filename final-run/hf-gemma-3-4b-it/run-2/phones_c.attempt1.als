```alloy
sig Phone {
    requests : set Phone
    connects : set Phone
    forward : set Phone
}

inv connect_count(phone) <= 1 {
    phone : Phone
}

inv forward_count(phone) <= 1 {
    phone : Phone
}

inv no_loop(phone) {
    phone : Phone
}

relation connects {
    auto : Phone, Phone
}

relation forward_to {
    auto : Phone, Phone
}

fact {
    all p : Phone | p.connects.card < p.requests.card
}

fact {
    all p : Phone | p.forward.card < p.requests.card
}

fact {
    for p : Phone | p.requests.any(r : Phone | p.connects.any(c : Phone | c == r))
    and p.connects.any(c : Phone | p.forward.any(f : Phone | f == c))
}
```