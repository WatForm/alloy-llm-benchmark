sig Picture {}

sig Client {
  loaned : set Picture,
  desires : set Picture
}

one sig Museum {
  permanent : set Picture,
  onDisplay : set Picture
}

fact atLeastOnePicture {
  some Picture
}

fact pictureOnDisplayOrLoaned {
  all p : Picture | p in Museum.onDisplay or some c : Client | p in c.loaned
}

fact permanentImpliesOnDisplay {
  all m : Museum | m.permanent in m.onDisplay
}

fact noOnDisplayAndLoaned {
  no Museum.onDisplay & Client.loaned
}

fact desiresNotEqualPermanent {
  all c : Client | c.desires != Museum.permanent
}

fact noDesiredAndLoaned {
  all c : Client | no c.desires & c.loaned
}

fact desiredImpliesLoaned {
  all p : Picture | p in Client.desires implies some c : Client | p in c.loaned
}

fact loanedSetsDisjoint {
  all disj c1, c2 : Client | no c1.loaned & c2.loaned
}