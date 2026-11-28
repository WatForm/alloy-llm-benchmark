sig Host {}

sig Link {
    from: Host,
    to: Host
}

fact {
    // Each Link is related to exactly one Host on both ends
    all l: Link | lone l.from and lone l.to
    
    // For every Link, its reverse Link also exists
    all l: Link | l in Link implies some l': Link | l'.from = l.to and l'.to = l.from
}