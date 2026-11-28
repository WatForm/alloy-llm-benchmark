sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

sig h { hState: HeapState }
sig hsn { hsnState: HeapState }

one sig root extends Node {}

pred clearMarks(hs1, hs2: HeapState) {
    hs2.marked = none and
    hs1.left = hs2.left and
    hs1.right = hs2.right
}

fun reachable(hs: HeapState, n: Node): set Node {
    n + (if some hs.left[n] then reachable(hs, hs.left[n]) else none) +
    (if some hs.right[n] then reachable(hs, hs.right[n]) else none)
}

pred mark(hs1: HeapState, from: Node, hs2: HeapState) {
    hs2.marked = reachable(hs1, from) and
    hs2.left = hs1.left and
    hs2.right = hs1.right
}

pred setFreeList(hs1, hs2: HeapState) {
    all n: Node | (n !in hs1.marked =>
        (n in reachable(hs2, hs2.freeList) and
        n.right = none and
        n in reachable(hs2, hs2.freeList))
    ) and
    all n: Node | (n in hs1.marked =>
        n.left = hs2.left[n] and
        n.right = hs2.right[n]
    ) and
    hs2.marked = hs1.marked
}

fact {
    some h.hState
    some hsn.hsnState
    h.hState != hsn.hsnState
    
    // Constraints for h, hsn, and root
    some hs1, hs2: HeapState | 
        clearMarks(h.hState, hs1) and
        mark(hs1, root, hs2) and
        setFreeList(hs1, hsn.hsnState)
}