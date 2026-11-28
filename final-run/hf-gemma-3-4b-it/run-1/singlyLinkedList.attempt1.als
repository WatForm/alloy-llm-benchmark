```alloy
sig List {
    header : set Node
}

sig Node {
    link : set Node
}

anti Node {
    -- Each element of "List" has a relation named "header" to no more than one "Node".
    header : 0..1 * Node

    -- Each element of "Node" has a relation named "link" to elements of "Node". For any element of "Node", "link" relates it to at most one element of "Node", and it may relate it to none.
    link : 0..1 * Node

    -- For every "List", either the list has no "header", or among the nodes reachable from the "header" by zero or more steps of following "link", there is at least one node whose "link" is absent.
    inv for all l: List {
        case l.header of
            [] -> true
            [n] -> some n.link == []
    }
}
```