sig Picture {}

sig Client {
    loaned: set Picture,
    desires: set Picture
}

sig Museum {
    permanent: set Picture,
    onDisplay: set Picture
} lone

fact {
    #Picture >= 1

    #Client >= 1

    all c: Client | 
        c.loaned in set Picture and c.desires in set Picture

    lone m: Museum |

    #m.permanent >= 0 
    
    #m.onDisplay >= 0

    all p: Picture | 
        p in m.onDisplay or p in c.loaned

    all p: Picture | 
        p in m.permanent implies p in m.onDisplay

    all p: Picture | 
        not (p in m.onDisplay and p in c.loaned)

    all c: Client | 
        c.desires != m.permanent

    all c: Client | 
        no p: Picture | p in c.desires and p in c.loaned

    all p: Picture | 
        p in c.desires implies some c': Client | p in c'.loaned

    all c1, c2: Client | 
        c1 != c2 implies no p: Picture | p in c1.loaned and p in c2.loaned
}