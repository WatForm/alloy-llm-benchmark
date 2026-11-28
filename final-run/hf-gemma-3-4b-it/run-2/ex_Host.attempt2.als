```alloy
sig Host {
    id : vid
}

sig Link {
    id : vid
    from : Host
    to : Host
}

fact Disjoint {
    all x, y : Host | x != y
    all x, y : Link | x != y
}

fact LinkConstraints {
    all l : Link | l.from != null /\ l.to != null
    all l : Link | l.from in Host /\ l.to in Host
}

fact ReverseLink {
    all l : Link | l.from.to = l.to.from
}

fact ReverseLinkExists {
    all l : Link | l.from.to in Link
}
```