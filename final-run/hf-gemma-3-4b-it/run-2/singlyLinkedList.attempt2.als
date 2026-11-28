```alloy
sig List {
    header : Node
}

sig Node {
    link : Node
}

property {
    all l : List | l.header != null implies
    exists n : Node | n in reachable(l.header, Node) implies
    not (exists n' : Node | n' in reachable(l.header, Node) and n' != l.header and n' = n)
}

property {
    all l : List | l.header == null implies true
}
```