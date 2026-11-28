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
    all p: Picture | p in Museum.onDisplay or some c: Client | p in c.loaned
    no p: Picture | p in Museum.onDisplay and (some c: Client | p in c.loaned)
}

fact PermanentImplyOnDisplay {
    all p: Picture | p in Museum.permanent implies p in Museum.onDisplay
}

fact DesireNotEqualPermanent {
    all c: Client | c.desires != Museum.permanent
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