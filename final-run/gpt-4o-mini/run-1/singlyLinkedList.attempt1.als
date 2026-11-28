module Model

sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact {
    all l: List | (l.header = none) or some n: Node | n in reachable(l.header) & n.link = none
}

pred reachable[n: Node] {
    n.link in Node + n
}

fact reachable {
    all n: Node | reachable[n]
}