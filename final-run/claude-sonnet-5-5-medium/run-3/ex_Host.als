abstract sig Node {}
sig Host {}
sig Link {
    from: one Host,
    to: one Host
}

fact ReverseLinkExists {
    all l: Link | some r: Link | r.from = l.to and r.to = l.from
}