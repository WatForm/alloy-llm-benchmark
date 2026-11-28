sig Picture {}

sig Client {
    loaned: set Picture,
    desires: set Picture
}

sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
}

one sig museum extends Museum {}

fact {
    // At least one picture
    #Picture >= 1 

    // At least one client
    #Client >= 1 

    // Each Picture is either onDisplay in the Museum or loaned to a Client
    all p: Picture | p in museum.onDisplay or p in Client.loaned

    // If a picture is permanent in a Museum, then it is onDisplay in that Museum 
    all p: Picture | p in museum.permanent implies p in museum.onDisplay

    // No Picture is both onDisplay in a Museum and loaned to any Client
    all p: Picture | (p in museum.onDisplay and p in Client.loaned) => false

    // A Client's desires cannot equal the permanent set of the Museum
    all c: Client | c.desires != museum.permanent

    // For every Client, no Picture is both in that client's desires and in that client's loaned set
    all c: Client | all p: Picture | (p in c.desires and p in c.loaned) => false

    // Every Picture that appears in the desires set of any Client is in the loaned set of at least one Client
    all p: Picture | (p in Client.desires) => some c: Client | p in c.loaned

    // For every two distinct Clients, no Picture is in both of their loaned sets
    all c1, c2: Client | c1 != c2 implies no p: Picture | p in c1.loaned and p in c2.loaned
}