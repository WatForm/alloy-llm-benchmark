sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h extends HeapState {}
one sig hsn extends HeapState {}

one sig root extends Node {}

pred clearMarks[before: HeapState, after: HeapState] {
    no after.marked
    before.left = after.left
    before.right = after.right
}

fun reachable[hs: HeapState, start: Node]: set Node {
    start.*(hs.left + hs.right)
}

pred mark[before: HeapState, from: Node, after: HeapState] {
    after.marked = reachable[before, from]
    after.left = before.left
    after.right = before.right
}

fun reachedFree[hs: HeapState]: set Node {
    hs.freeList.*(hs.left)
}

pred setFreeList[before: HeapState, after: HeapState] {
    all n: reachedFree[after] | n not in before.marked
    all n: (Node - before.marked) | {
        no n.(after.right)
        n.(after.left) in reachedFree[after]
        n in reachedFree[after]
    }
    all n: before.marked | {
        n.(after.left) = n.(before.left)
        n.(after.right) = n.(before.right)
    }
    after.marked = before.marked
}

fact {
    some h1, h2: HeapState | clearMarks[h, h1] and mark[h1, root, h2] and setFreeList[h2, hsn]
}