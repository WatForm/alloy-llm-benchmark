sig Picture {}
sig Client {
    loaned: Picture,
    desires: Picture
}
sig Museum {
    permanent: Picture,
    onDisplay: Picture
}

fact {
    #Picture >= 1
    #Client >= 1
    #Museum = 1

    Picture subset (Museum.onDisplay + Client.loaned)

    Museum.permanent subset Museum.onDisplay

    Museum.onDisplay & Client.loaned = none

    all c: Client | c.desires != Museum.permanent

    all c: Client | c.desires & c.loaned = none

    Client.desires subset Client.loaned

    all c1, c2: Client | c1 != c2 implies c1.loaned & c2.loaned = none
}