sig Host {}

sig Link {
    from: one Host,
    to: one Host
}

fact hasReverse {
    all l: Link | some r: Link | r.from = l.to && r.to = l.from
}