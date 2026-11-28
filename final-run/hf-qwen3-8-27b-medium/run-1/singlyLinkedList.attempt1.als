sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact disjoint_List_Node {
    disjoint List, Node
}

fact list_constraint {
    all l: List | l.header = none || (l.header.*link & {n: Node | n.link = none}) != none
}