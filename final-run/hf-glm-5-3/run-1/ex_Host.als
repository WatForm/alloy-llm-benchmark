sig Host {
}

sig Link {
  from : one Host,
  to : one Host
}

fact reverseOfLink {
  all l : Link |
    some rev : Link |
      rev.from = l.to and
      rev.to = l.from
}