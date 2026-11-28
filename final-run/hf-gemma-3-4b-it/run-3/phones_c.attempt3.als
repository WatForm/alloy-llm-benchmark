```alloy
sig Phone {
    requests : set Phone
    connects : set Phone
    forward : set Phone
}

inv maintains_requests {
    all p : Phone | p.requests.length <= 100
}

inv maintains_connects {
    all p : Phone |
    length(p.connects) <= 1
}

inv maintains_forward {
    all p : Phone |
    length(p.forward) <= 1
}
```