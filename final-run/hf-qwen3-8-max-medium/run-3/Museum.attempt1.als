sig Picture {}

sig Client {
    loaned: set Picture,
    desires: set Picture
}

one sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

fact {
    some Picture
}

fact {
    some Client
}

fact {
    all p: Picture | p in Museum.onDisplay or (some c: Client | p in c.loaned)
}

fact {
    all p: Picture | p in Museum.permanent implies p in Museum.onDisplay
}

fact {
    no p: Picture | p in Museum.onDisplay and (some c: Client | p in c.loaned)
}

fact {
    all c: Client | c.desires != Museum.permanent
}

fact {
    all c: Client | no c.desires & c.loaned
}

fact {
    all p: Picture | (some c: Client | p in c.desires) implies (some c: Client | p in c.loaned)
}

fact {
    all c1, c2: Client | c1 != c2 implies no c1.loaned & c2.loaned
}