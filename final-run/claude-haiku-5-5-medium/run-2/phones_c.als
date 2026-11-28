sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact ConnectsCondition {
  connects in { p, q: Phone | some r: p.requests | q in r.*forward and no q.forward }
}

fact UniqueConnectTarget {
  all q: Phone | lone connects.q
}