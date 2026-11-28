sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig root in Node {}

sig h in HeapState {}
sig hsn in HeapState {}

fact {
    one h
    one hsn
}

pred clearMarks[s1, s2: HeapState] {
    no s2.marked
    s1.left = s2.left
    s1.right = s2.right
}

fun reachable[s: HeapState, n: Node]: set Node {
    n.*(s.left + s.right)
}

pred mark[s1: HeapState, from: Node, s2: HeapState] {
    s2.marked = reachable[s1, from]
    s2.left = s1.left
    s2.right = s1.right
}

pred setFreeList[s1, s2: HeapState] {
    (s2.freeList).*(s2.left) in (Node - s1.marked)
    all n: Node - s1.marked | {
        no n.(s2.right)
        n.(s2.left) in (s2.freeList).*(s2.left)
        n in (s2.freeList).*(s2.left)
    }
    all n: s1.marked | {
        n.(s2.left) = n.(s1.left)
        n.(s2.right) = n.(s1.right)
    }
    s2.marked = s1.marked
}

fact {
    some s1, s2: HeapState |
        clearMarks[h, s1] and mark[s1, root, s2] and setFreeList[s2, hsn]
}