sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact disjointSets {
    disj List, Node
}

fact listStructure {
    all l: List |
        no l.header or
        some n: (l.header.link)* | no n.link
}