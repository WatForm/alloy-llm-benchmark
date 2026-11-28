sig Host {}
disj sig Link {
  from: one Host
  to: one Host
}

fact ReverseLink {
  all l: Link | some r: Link | r.from = l.to && r.to = l.from
}