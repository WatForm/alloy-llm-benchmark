sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  connects in { p1, p2: Phone | some p: p1.requests | p2 in p.*forward and no p2.forward }
  all p: Phone | lone connects.p
}