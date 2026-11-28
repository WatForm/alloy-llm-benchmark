```alloy
sig List {
    header : set Node
}

sig Node {
    link : set Node
}

anti Node {
    header : 0..1 * Node
    link : 0..1 * Node
    inv for all l: List {
        case l.header of
            [] -> true
            [n] -> some n.link == []
    }
}
```