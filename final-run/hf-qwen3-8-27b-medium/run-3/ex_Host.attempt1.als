sig Host {}

sig Link {
    from: one Host,
    to: one Host
}

fact {
    all l: Link | some l': Link | l'.from = l.to && l'.to = l.from
}