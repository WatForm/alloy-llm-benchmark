sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  all p1, p2: Phone | p1->p2 in connects => (some q: p1.requests | p2 in q.*forward and no p2.forward)
  all p: Phone | lone (connects.p)
}