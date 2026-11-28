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

  all p: Picture | p in Museum.onDisplay or some c: Client | p in c.loaned
  all p: Picture | p in Museum.permanent implies p in Museum.onDisplay
  all p: Picture | not (p in Museum.onDisplay and some c: Client | p in c.loaned)
  all c: Client | c.desires != Museum.permanent
  all c: Client | no p: Picture | p in c.desires and p in c.loaned
  all p: Picture | (some c: Client | p in c.desires) implies (some c: Client | p in c.loaned)
  all c1, c2: Client | c1 != c2 implies no p: Picture | p in c1.loaned and p in c2.loaned
}