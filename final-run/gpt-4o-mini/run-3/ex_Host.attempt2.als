sig Host {}

sig Link {
    from: Host,
    to: Host
}

fact {
    all l: Link |
        l.from in Host and
        l.to in Host
}

fact {
    all l: Link | 
        Link = Link + Link {
            from = l.to, 
            to = l.from
        }
}