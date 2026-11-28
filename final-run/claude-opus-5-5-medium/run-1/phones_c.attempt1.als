sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact ConnectsFollowRequests {
  connects in { a, c: Phone | some b: a.requests | c in b.*forward and no c.forward }
}

fact InjectiveConnects {
  all p: Phone | lone connects.p
}