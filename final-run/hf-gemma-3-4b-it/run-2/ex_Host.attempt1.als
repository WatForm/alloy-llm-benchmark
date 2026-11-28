```alloy
sig Host {
    var id : vid
}

sig Link {
    var id : vid
    from : Host
    to : Host
}

fact Disjoint {
    all x, y : Host | x != y
    all x, y : Link | x != y
}

fact LinkConstraints {
    all l : Link | l.from != null /\ l.to != null
    all l : Link | l.from ^ l.to in Host
}

fact ReverseLink {
    all l : Link | l.from.to = l.to.from
    all l : Link | l.to.from = l.from
}

fact ReverseLinkExists {
    all l : Link | l.from.to in Link
}
```