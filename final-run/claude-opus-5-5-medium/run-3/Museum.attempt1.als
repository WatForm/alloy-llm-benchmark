sig Picture {}

sig Client {
  loaned : set Picture,
  desires : set Picture
}

one sig Museum {
  permanent : set Picture,
  onDisplay : set Picture
}

fact AtLeastOne {
  some Picture
  some Client
}

fact AllPicturesLocated {
  all p : Picture | p in Museum.onDisplay or p in Client.loaned
}

fact PermanentOnDisplay {
  all m : Museum, p : Picture | p in m.permanent implies p in m.onDisplay
}

fact NotBothDisplayAndLoaned {
  no p : Picture | p in Museum.onDisplay and p in Client.loaned
}

fact DesiresNotPermanent {
  all c : Client | c.desires != Museum.permanent
}

fact NoDesireLoaned {
  all c : Client | no p : Picture | p in c.desires and p in c.loaned
}

fact DesiredAreLoaned {
  all p : Picture | p in Client.desires implies some c : Client | p in c.loaned
}

fact DisjointLoans {
  all disj c1, c2 : Client | no p : Picture | p in c1.loaned and p in c2.loaned
}