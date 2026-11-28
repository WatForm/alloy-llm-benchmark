sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  connects in {p: Phone, q: Phone | some p.requests and q in p.requests.*forward and no q.forward}
}

fact {
  ~connects in Phone -> lone Phone
}