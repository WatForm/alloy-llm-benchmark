some sig Picture {}

some sig Client {
    loaned: set Picture,
    desires: set Picture
}

one sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

fact {
    all p: Picture | p in Museum.onDisplay or p in Client.loaned
    all m: Museum | m.permanent in m.onDisplay
    all m: Museum, c: Client | no (m.onDisplay & c.loaned)
    all c: Client | c.desires != Museum.permanent
    all c: Client | no (c.desires & c.loaned)
    Client.desires in Client.loaned
    all c1, c2: Client | c1 != c2 implies no (c1.loaned & c2.loaned)
}