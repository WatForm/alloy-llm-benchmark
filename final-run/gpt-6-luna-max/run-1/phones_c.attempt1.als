sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  all p: Phone, q: p.connects |
    some r: p.requests |
      q in r.*forward and no q.forward

  all q: Phone | lone connects.q
}