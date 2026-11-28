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
    some Client
}

fact EveryPictureDisplayedOrLoaned {
    all p: Picture | p in Museum.onDisplay or p in Client.loaned
}

fact PermanentOnDisplay {
    all m: Museum | m.permanent in m.onDisplay
}

fact NoDisplayedAndLoaned {
    no p: Picture | p in Museum.onDisplay and p in Client.loaned
}

fact DesiresNotPermanent {
    all c: Client | c.desires != Museum.permanent
}

fact NoDesiredAndLoadedSameClient {
    all c: Client | no (c.desires & c.loaned)
}

fact DesiredIsLoaned {
    all p: Picture | p in Client.desires implies p in Client.loaned
}

fact LoanedDisjoint {
    all c1, c2: Client | c1 != c2 implies no (c1.loaned & c2.loaned)
}