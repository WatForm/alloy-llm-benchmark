sig List {
    header: lone Node
}

sig Node {
    link: lone Node
}

fact Acyclic {
    all l: List | no l.header or some n: l.header.*link | no n.link
}

Wait, the disjointness of List and Node is already guaranteed because top-level signatures are disjoint in Alloy.