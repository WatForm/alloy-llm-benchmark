some sig Picture {}

some sig Client {
  loaned: set Picture,
  desires: set Picture
}

one sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact {
  all p: Picture |
    p in Museum.onDisplay or some c: Client | p in c.loaned

  Museum.permanent in Museum.onDisplay

  no p: Picture |
    p in Museum.onDisplay and some c: Client | p in c.loaned

  all c: Client |
    c.desires != Museum.permanent

  all c: Client |
    no c.desires & c.loaned

  all p: Client.desires |
    some c: Client | p in c.loaned

  all disj c1, c2: Client |
    no c1.loaned & c2.loaned
}