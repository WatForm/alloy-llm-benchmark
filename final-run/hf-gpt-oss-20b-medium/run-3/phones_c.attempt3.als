sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact PhoneFacts {
  all p: Phone | #( {q: Phone | q.connects = p} ) <= 1
  all a, b: Phone | a.connects = b implies
    some r: a.requests | b in r.(forward^*) && b.forward = none
}