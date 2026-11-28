sig Picture {}
sig Client { loaned: Picture, desires: Picture }
sig Museum { permanent: Picture, onDisplay: Picture }

#Picture >= 1
#Client >= 1
#Museum = 1
Picture = onDisplay[Museum] + loaned[Client]
permanent => onDisplay
onDisplay[Museum] & loaned[Client] = none
all c: Client | c.desires != permanent[Museum]
all c: Client | c.desires & c.loaned = none
desires[Client] <= loaned[Client]
all c1, c2: Client | c1 != c2 => c1.loaned & c2.loaned = none