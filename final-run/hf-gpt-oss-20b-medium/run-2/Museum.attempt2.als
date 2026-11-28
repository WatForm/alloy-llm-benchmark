sig Picture {}
sig Client {
    loaned: set Picture,
    desires: set Picture
}
sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

fact DisjointSets {
    disjoint Picture, Client, Museum
}

fact OneMuseum {
    one Museum
}

fact AtLeastOnePicture {
    some Picture
}

fact AtLeastOneClient {
    some Client
}

fact PicturePlacement {
    all p: Picture | (some m: Museum | p in m.onDisplay) or (some c: Client | p in c.loaned)
    no p: Picture | (some m: Museum | p in m.onDisplay) and (some c: Client | p in c.loaned)
}

fact PermanentImplyOnDisplay {
    all m: Museum | all p: Picture | (p in m.permanent) implies (p in m.onDisplay)
}

fact DesireNotEqualPermanent {
    all m: Museum | all c: Client | c.desires != m.permanent
}

fact DesiresDisjointLoaned {
    all c: Client | no p: Picture | p in c.desires and p in c.loaned
}

fact DesiredIsLoaned {
    all p: Picture | (some c: Client | p in c.desires) implies (some d: Client | p in d.loaned)
}

fact LoanedSetsDisjoint {
    all c1, c2: Client | c1 != c2 implies no p: Picture | p in c1.loaned and p in c2.loaned
}