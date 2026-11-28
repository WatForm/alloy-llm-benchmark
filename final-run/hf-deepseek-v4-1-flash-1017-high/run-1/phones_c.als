sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact ConnectsDefinition {
  all p, q: Phone |
    q in p.connects implies
      (some r: Phone |
        r in p.requests and q in r.*forward and no q.forward)
}

fact UniqueConnectTarget {
  all q: Phone |
    lone p: Phone |
      q in p.connects
}