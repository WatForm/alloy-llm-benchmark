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
    some Picture
    some Client
    one Museum
}

fact {
    all p: Picture | (some m: Museum | p in m.onDisplay) or (some c: Client | p in c.loaned)
}

fact {
    all m: Museum | m.permanent in m.onDisplay
}

fact {
    all m: Museum, c: Client | no (m.onDisplay & c.loaned)
}

fact {
    all c: Client, m: Museum | c.desires != m.permanent
}

fact {
    all c: Client | no (c.desires & c.loaned)
}

fact {
    all p: Picture | (some c: Client | p in c.desires) implies (some c2: Client | p in c2.loaned)
}

fact {
    all disj c1, c2: Client | no (c1.loaned & c2.loaned)
}