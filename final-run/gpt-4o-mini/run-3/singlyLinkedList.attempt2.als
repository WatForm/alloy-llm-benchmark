sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fun reachable(n: Node): set Node {
    let r = if n.link = none then none else reachable(n.link) in
    n + r
}

fact {
    all l: List | 
        (l.header = none or  
        some n: reachable(l.header) | 
            n.link = none)
}