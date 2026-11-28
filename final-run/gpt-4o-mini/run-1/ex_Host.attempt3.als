sig Host {}

sig Link {
    from: Host,
    to: Host
}

fact {
    all l: Link | 
        l.from in Host and l.to in Host

    all l: Link | 
        l in Link implies (some l': Link | l'.from = l.to and l'.to = l.from)
}