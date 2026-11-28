sig Picture {}
sig Client {
  loaned: set Picture,
  desires: set Picture
}
one sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact NonEmpty {
  some Picture
  some Client
}

fact Coverage {
  all p: Picture | (p in Museum.onDisplay) or (some c: Client | p in c.loaned)
}

fact PermanentOnDisplay {
  all p: Picture | ((p in Museum.permanent) implies (p in Museum.onDisplay))
}

fact NoDisplayLoaned {
  all p: Picture | not ((p in Museum.onDisplay) and (some c: Client | p in c.loaned))
}

fact DesiresNotPermanent {
  all c: Client | c.desires != Museum.permanent
}

fact DesiresDisjointLoaned {
  all c: Client | no (c.desires & c.loaned)
}

fact DesiresLoanedSomewhere {
  all p: Picture | ((some c: Client | p in c.desires) implies (some c: Client | p in c.loaned))
}

fact LoanedUniqueClient {
  all disj c1, c2: Client | no (c1.loaned & c2.loaned)
}