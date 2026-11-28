some sig Picture {}

some sig Client {
  loaned: set Picture,
  desires: set Picture
}

one sig Museum {
  permanent: set Picture,
  onDisplay: set Picture
}

fact EveryPictureDisplayedOrLoaned {
  all p: Picture | p in Museum.onDisplay or p in Client.loaned
}

fact PermanentIsOnDisplay {
  all m: Museum | m.permanent in m.onDisplay
}

fact NotBothDisplayedAndLoaned {
  no Museum.onDisplay & Client.loaned
}

fact DesiresNotEqualPermanent {
  all c: Client, m: Museum | c.desires != m.permanent
}

fact NoDesiredAndLoanedBySameClient {
  all c: Client | no c.desires & c.loaned
}

fact DesiredPicturesAreLoaned {
  Client.desires in Client.loaned
}

fact LoanedSetsDisjoint {
  all disj c1, c2: Client | no c1.loaned & c2.loaned
}