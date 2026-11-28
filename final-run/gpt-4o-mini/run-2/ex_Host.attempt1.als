sig Host {}

sig Link {
    from: Host,
    to: Host
}

fact {
    all l: Link | 
        l.from in Host and 
        l.to in Host and 
        Link.from = l.to and 
        Link.to = l.from
} 

fact {
    all l: Link | 
        l in Link
} 

fact {
    all l: Link | 
        Link.from = l.to and 
        Link.to = l.from
} 

disj Host, Link