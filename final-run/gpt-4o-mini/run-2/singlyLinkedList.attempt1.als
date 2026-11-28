signature List {}

signature Node {
    link: lone Node
}

fact {
    // Each List has a relation named header to at most one Node
    all l: List | lone h: Node | l.header = h
    
    // For every Node, link relates it to at most one Node
    all n: Node | lone n.link

    // For every List, either the list has no header, or there is at least one node reachable from the header
    // whose link is absent
    all l: List {
        l.header = none or
        some n: Node | (n in reachable(l.header) and n.link = none)
    }
}

// Helper function to find reachable nodes
fun reachable(n: Node): set Node {
    n + (if n.link = none then none else reachable(n.link))
}