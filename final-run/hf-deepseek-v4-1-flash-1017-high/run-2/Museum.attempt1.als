sig Picture {}
sig Client {
  loaned: set Picture,
  desires: set Picture
}
one sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact { some Picture }
fact { some Client }

fact {
  all p: Picture, m: Museum | p in m.permanent implies p in m.onDisplay
}

fact {
  all p: Picture | p in Museum.onDisplay or p in Client.loaned
}

fact {
  all p: Picture, m: Museum, c: Client |
    not (p in m.onDisplay and p in c.loaned)
}

fact {
  all c: Client | c.desires != Museum.permanent
}

fact {
  all c: Client | no (c.desires & c.loaned)
}

fact {
  all p: Picture |
    (some c: Client | p in c.desires) implies
    (some c: Client | p in c.loaned)
}

fact {
  all c1, c2: Client |
    c1 != c2 implies no (c1.loaned & c2.loaned)
}