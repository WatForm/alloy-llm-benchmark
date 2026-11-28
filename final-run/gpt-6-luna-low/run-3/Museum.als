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
    (some m: Museum | p in m.onDisplay) or
    (some c: Client | p in c.loaned)

  all m: Museum | m.permanent in m.onDisplay

  all m: Museum, c: Client |
    no (m.onDisplay & c.loaned)

  all c: Client, m: Museum |
    c.desires != m.permanent

  all c: Client |
    no (c.desires & c.loaned)

  all c: Client, p: c.desires |
    some other: Client | p in other.loaned

  all disj c1, c2: Client |
    no (c1.loaned & c2.loaned)
}