sig Node {}

sig HeapState {
    left: Node -> lone Node
    right: Node -> lone Node
    marked: Node
    freeList: lone Node
}

one sig root extends Node {}

one sig h extends HeapState {}

one sig hsn extends HeapState {}

def reachable[hs: HeapState, start: Node] : set Node {
    let step = hs.left + hs.right |
    start.*step
}

pred clearMarks(before: HeapState, after: HeapState) {
    after.marked = none
    before.left = after.left
    before.right = after.right
}

pred mark(before: HeapState, from: Node, after: HeapState) {
    after.marked = reachable[before, from]
    after.left = before.left
    after.right = before.right
}

pred setFreeList(before: HeapState, after: HeapState) {
    let flReach = after.freeList.*after.left |
        all n: flReach | n not in before.marked

    all n: Node - before.marked {
        no after.right[n]
        all l: after.left[n] | l in flReach
        n in flReach
    }

    all n: before.marked {
        after.left[n] = before.left[n]
        after.right[n] = before.right[n]
    }

    after.marked = before.marked
}

fact {
    some hs1, hs2: HeapState |
        clearMarks[h, hs1] and
        mark[hs1, root, hs2] and
        setFreeList[hs2, hsn]
}