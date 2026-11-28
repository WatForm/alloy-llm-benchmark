sig Node {}

one sig root extends Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h in HeapState {}
one sig hsn in HeapState {}

pred clearMarks[before: HeapState, after: HeapState] {
    no after.marked
    after.left = before.left
    after.right = before.right
}

fun reachable[hs: HeapState, start: Node]: set Node {
    start.*(hs.left + hs.right)
}

pred mark[before: HeapState, from: Node, after: HeapState] {
    after.marked = reachable[before, from]
    after.left = before.left
    after.right = before.right
}

pred setFreeList[before: HeapState, after: HeapState] {
    all n: (after.freeList.*(after.left)) | n not in before.marked
    all n: Node - before.marked | {
        no after.right[n]
        (some after.left[n] implies after.left[n] in (after.freeList.*(after.left)))
        n in (after.freeList.*(after.left))
    }
    all n: before.marked | {
        after.left[n] = before.left[n]
        after.right[n] = before.right[n]
    }
    after.marked = before.marked
}

fact {
    some hs1, hs2: HeapState | {
        clearMarks[h, hs1]
        mark[hs1, root, hs2]
        setFreeList[hs2, hsn]
    }
}