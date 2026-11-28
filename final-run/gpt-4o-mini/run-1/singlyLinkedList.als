sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact {
    all l: List | (l.header = none) or (
        let reachableNodes = {n: Node | n in reachable(l.header)} |
        some n: reachableNodes | n.link = none
    )
}

fun reachable[n: Node]: Node {
    n + (if n.link = none then none else reachable[n.link])
}