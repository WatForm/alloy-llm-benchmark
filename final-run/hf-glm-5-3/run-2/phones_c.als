sig Phone {
  requests : set Phone,
  connects : lone Phone,
  forward : lone Phone
}

fact {
  all p1, p2 : Phone |
    p2 in p1.connects implies
      some d : p1.requests |
        p2 in d.*forward and no p2.forward
}

fact {
  all p : Phone |
    lone p.~connects
}