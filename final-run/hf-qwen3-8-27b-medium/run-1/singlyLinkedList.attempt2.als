sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact list_constraint {
    all l: List | l.header = none || some n: l.header.*link | n.link = none
}