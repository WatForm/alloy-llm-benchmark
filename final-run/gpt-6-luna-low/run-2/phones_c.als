sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact ConnectsConstraints {
  all p, q: Phone |
    q in p.connects implies
      (some r: p.requests | q in r.*forward and no q.forward)

  all disj p1, p2: Phone |
    no (p1.connects & p2.connects)
}