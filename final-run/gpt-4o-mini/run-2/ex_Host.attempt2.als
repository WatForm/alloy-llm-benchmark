sig Host {}

sig Link {
    from: Host,
    to: Host
}

fact {
    all l: Link | 
        l in Link
}

fact {
    all l: Link | 
        Link.from = l.to implies Link.to = l.from
}

fact {
    all l: Link | 
        Link.from = l.to and 
        Link.to = l.from in Link
}

disj Host, Link