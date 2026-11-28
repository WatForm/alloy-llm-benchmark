sig Phone {
  requests : set Phone,
  connects : lone Phone,
  forward : lone Phone
}

fact {
  all p, q : Phone |
    p -> q in connects implies
      (some r : Phone |
        r in p.requests
        and q in r.*forward
        and no q.forward)
}

fact {
  lone ~connects
}