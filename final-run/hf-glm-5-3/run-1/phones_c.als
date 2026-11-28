sig Phone {
  requests : set Phone,
  connects : lone Phone,
  forward : lone Phone
}

fact {
  all p : Phone | all c : p.connects |
    some r : p.requests | c in r.*forward and no c.forward
}

fact {
  all c : Phone | lone connects.c
}