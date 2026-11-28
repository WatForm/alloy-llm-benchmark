sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact PhoneFacts {
  // No phone can be the target of connects from more than one phone.
  all p: Phone | #( {q: Phone | connects[q] = p} ) <= 1

  // Each connects pair must originate from a Phone that has a request
  // leading via zero or more forward links to the target, which itself
  // does not forward to any phone.
  all p1, p2: Phone | connects[p1] = p2 implies
      some r: p1.requests | p2 in r.(forward*) && forward[p2] = none
}