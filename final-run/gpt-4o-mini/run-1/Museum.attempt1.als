sig Picture { }

sig Client {
    loaned: set Picture,
    desires: set Picture
}

sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

one sig MuseumInstance extends Museum { }

fact {

    // Constraints from the description
    #Picture >= 1
    #Client >= 1

    // Constraints for Museum and Pictures
    all p: Picture | p in MuseumInstance.onDisplay or p in Client.loaned

    // If a picture is permanent in a Museum, then it is onDisplay in that Museum
    all p: Picture | p in MuseumInstance.permanent implies p in MuseumInstance.onDisplay

    // No Picture is both onDisplay in a Museum and loaned to any Client
    all p: Picture | (p in MuseumInstance.onDisplay) implies (p !in Client.loaned)

    // A Client's desires cannot equal the permanent set of the Museum
    all c: Client | c.desires != MuseumInstance.permanent

    // For every Client, no Picture is both in that client's desires and in that client's loaned set
    all c: Client | c.desires & c.loaned = none

    // Every Picture that appears in the desires set of any Client is in the loaned set of at least one Client
    all p: Picture | (p in Client.desires) implies (some c: Client | p in c.loaned)

    // For every two distinct Clients, no Picture is in both of their loaned sets
    all c1, c2: Client | c1 != c2 implies (c1.loaned & c2.loaned = none)
}