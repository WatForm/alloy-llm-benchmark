sig Host {}

sig Link {
  from: one Host
  to:   one Host
}

disjoint Host, Link

fact {
  all l: Link | some rev: Link | rev.from = l.to and rev.to = l.from
}