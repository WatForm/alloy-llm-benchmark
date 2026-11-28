sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  all p1, p2: Phone | p1 -> p2 in connects implies {
    some p1.requests
    some q: p1.requests | p2 in q.*forward
    no p2.forward
  }
}

fact {
  all p2: Phone | lone p1: Phone | p1 -> p2 in connects
}