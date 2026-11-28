sig Phone {}

requests: Phone -> set Phone
connects: Phone -> lone Phone
forward: Phone -> lone Phone

fact {
  // No Phone can be the target of connects from more than one Phone
  all q: Phone | #( {p: Phone | connects[p] = q} ) <= 1

  // Each connects pair must originate from a Phone that has a request leading
  // via zero or more forward links to the target phone, which itself is a
  // terminal (does not forward to any other phone)
  all a, b: Phone | connects[a] = b implies (
    some r: a.requests | b in r.(forward^*) && forward[b] = none
  )
}