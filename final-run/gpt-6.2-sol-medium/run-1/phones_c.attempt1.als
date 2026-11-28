sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  all p: Phone | p.connects in (p.requests.*forward & {q: Phone | no q.forward})
  all p: Phone | lone connects.p
}