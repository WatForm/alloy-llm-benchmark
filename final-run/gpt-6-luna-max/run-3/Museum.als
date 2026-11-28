sig Picture {}

sig Client {
  loaned: set Picture,
  desires: set Picture
}

sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact {
  some Picture
  some Client
  one Museum

  all p: Picture |
    p in Museum.onDisplay or p in Client.loaned

  all m: Museum |
    m.permanent in m.onDisplay

  no p: Picture |
    p in Museum.onDisplay and p in Client.loaned

  all c: Client |
    c.desires != Museum.permanent

  all c: Client |
    no (c.desires & c.loaned)

  all p: Picture |
    (some c: Client | p in c.desires) implies
    (some c: Client | p in c.loaned)

  all disj c1, c2: Client |
    no (c1.loaned & c2.loaned)
}