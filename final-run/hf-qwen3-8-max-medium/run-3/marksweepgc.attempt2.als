sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h in HeapState {}
one sig hsn in HeapState {}
one sig root in Node {}

pred clearMarks[bs: HeapState, as: HeapState] {
    no as.marked
    as.left = bs.left
    as.right = bs.right
}

fun reachable[hs: HeapState, start: Node]: set Node {
    start.*(hs.left + hs.right)
}

pred mark[bs: HeapState, from: Node, as: HeapState] {
    as.marked = reachable[bs, from]
    as.left = bs.left
    as.right = bs.right
}

pred setFreeList[bs: HeapState, as: HeapState] {
    (as.freeList).*(as.left) in (Node - bs.marked)
    all n: Node - bs.marked | {
        no n.(as.right)
        n.(as.left) in (as.freeList).*(as.left)
        n in (as.freeList).*(as.left)
    }
    all n: bs.marked | {
        n.(as.left) = n.(bs.left)
        n.(as.right) = n.(bs.right)
    }
    as.marked = bs.marked
}

fact {
    some hs1, hs2: HeapState | {
        clearMarks[h, hs1]
        mark[hs1, root, hs2]
        setFreeList[hs2, hsn]
    }
}