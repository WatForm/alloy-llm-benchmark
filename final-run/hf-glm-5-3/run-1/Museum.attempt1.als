sig Picture {}

sig Client {
  loaned : set Picture,
  desires : set Picture
}

one sig Museum {
  permanent : set Picture,
  onDisplay : set Picture
}

fact {
  some Picture
  some Client
}

fact {
  // Every Picture is either onDisplay in the Museum or loaned to a Client
  all p : Picture | p in Museum.onDisplay or some c : Client | p in c.loaned

  // If a picture is permanent in the Museum, then it is onDisplay in that Museum
  all p : Museum.permanent | p in Museum.onDisplay

  // No Picture is both onDisplay in the Museum and loaned to any Client
  no Museum.onDisplay & Client.loaned

  // A Client's desires cannot equal the permanent set of the Museum
  all c : Client | c.desires != Museum.permanent

  // No Picture is both in a client's desires and in that client's loaned set
  all c : Client | no c.desires & c.loaned

  // Every Picture in any client's desires is in the loaned set of at least one Client
  all p : Picture | p in Client.desires implies some c : Client | p in c.loaned

  // Loaned sets of distinct clients are disjoint
  all c1, c2 : Client | c1 != c2 implies no c1.loaned & c2.loaned
}