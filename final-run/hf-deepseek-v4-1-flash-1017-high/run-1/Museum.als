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
}

fact {
  all p: Picture | p in Museum.onDisplay or p in Client.loaned
}

fact {
  all p: Picture | p in Museum.permanent implies p in Museum.onDisplay
}

fact {
  no (Museum.onDisplay & Client.loaned)
}

fact {
  all c: Client | c.desires != Museum.permanent
}

fact {
  all c: Client | no (c.desires & c.loaned)
}

fact {
  all p: Picture | p in Client.desires implies p in Client.loaned
}

fact {
  all c1, c2: Client | c1 != c2 implies no (c1.loaned & c2.loaned)
}