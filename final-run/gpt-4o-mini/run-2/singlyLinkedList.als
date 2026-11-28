signature List {
    header: lone Node
}

signature Node {
    link: lone Node
}

fact {
    // Each List has a relation named header to no more than one Node
    
    // For every List, either the list has no header, or there is at least one node reachable from the header
    // whose link is absent
    all l: List {
        l.header = none or
        some n: Node | n in reachable(l.header) and n.link = none
    }
}

// A recursive predicate to find reachable nodes
pred reachable(n: Node) {
    n in Node and (n.link = none or reachable(n.link))
}