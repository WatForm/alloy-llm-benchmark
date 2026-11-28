sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

disjoint List, Node

fact {
    all l: List |
        l.header = none
        or some n: l.header.*link | no n.link
}