sig Phone {
    requests : set Phone
    connects : set Phone
    forward : set Phone
}

inv maintains_requests {
    for p in Phone:
        all p in p.requests
}

inv maintains_connects {
    for p in Phone:
        all c in p.connects:
            if p.requests.contains(c) then
                c.forward.contains(p)
            else
                false
}

inv maintains_forward {
    for p in Phone:
        all f in p.forward:
            if f.requests.contains(p) then
                p.connects.contains(f)
            else
                false
}