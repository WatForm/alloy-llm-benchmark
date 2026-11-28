sig Picture {}

sig Client {
  loaned: set Picture,
  desires: set Picture
}

one sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact Disjointness {
  no Picture & Client
  no Picture & Museum
  no Client & Museum
}

fact Existence {
  some Picture
  some Client
}

fact PictureLocation {
  all p: Picture | p in Museum.onDisplay or p in Client.loaned
}

fact PermanentImpliesOnDisplay {
  Museum.permanent in Museum.onDisplay
}

fact DisplayNotLoaned {
  no Museum.onDisplay & Client.loaned
}

fact DesiresNotPermanent {
  all c: Client | c.desires != Museum.permanent
}

fact DesiresNotLoanedToSelf {
  all c: Client | no c.desires & c.loaned
}

fact DesiredIsLoaned {
  Client.desires in Client.loaned
}

fact LoanedUniquely {
  all disj c1, c2: Client | no c1.loaned & c2.loaned
}