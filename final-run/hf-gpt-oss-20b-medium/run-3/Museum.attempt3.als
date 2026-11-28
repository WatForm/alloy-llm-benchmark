sig Picture {}

sig Client {
    loaned: set Picture,
    desires: set Picture
}

sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

fact {
    one Museum
    some Picture
    some Client
}

fact {
    all p: Picture |
        one m: Museum | (p in m.onDisplay) or (some c: Client | p in c.loaned)
}

fact {
    all p: Picture |
        one m: Museum | (p in m.permanent) implies (p in m.onDisplay)
}

fact {
    all p: Picture |
        one m: Museum | not (p in m.onDisplay and (some c: Client | p in c.loaned))
}

fact {
    all c: Client |
        one m: Museum | c.desires != m.permanent
}

fact {
    all c: Client |
        c.desires & c.loaned = none
}

fact {
    all p: Picture |
        (some c: Client | p in c.desires) implies (some c: Client | p in c.loaned)
}

fact {
    all c, c': Client |
        c != c' implies (c.loaned & c'.loaned = none)
}