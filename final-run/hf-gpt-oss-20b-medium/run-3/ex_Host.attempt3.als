sig Host {}

sig Link {
  from: one Host,
  to:   one Host
}

fact {
  all l: Link | some lr: Link | lr.from = l.to && lr.to = l.from
}