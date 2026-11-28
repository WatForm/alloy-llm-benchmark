sig Node {}

sig HeapState {
    left: Node -> Node,
    right: Node -> Node,
    marked: set Node,
    freeList: lone Node
}

one root: Node

sig h extends HeapState {}
sig hsn extends HeapState {}

fact {
    |h| = 1
    |hsn| = 1
    all hs: HeapState | all n: Node | hs.left[n] is lone Node
    all hs: HeapState | all n: Node | hs.right[n] is lone Node
}

fun reachable(h: HeapState, start: Node): Node {
    start + start * (h.left + h.right)
}

fun freeListReach(h: HeapState): Node {
    h.freeList + h.freeList * h.left
}

pred clearMarks(before, after: HeapState) {
    after.marked = none
    before.left = after.left
    before.right = after.right
}

pred mark(before: HeapState, from: Node, after: HeapState) {
    after.marked = reachable(before, from)
    after.left = before.left
    after.right = before.right
}

pred setFreeList(before: HeapState, after: HeapState) {
    freeListReach(after) subset (Node - before.marked)
    all n: Node - before.marked |
        after.right[n] = none &&
        after.left[n] subset freeListReach(after) &&
        n in freeListReach(after)
    all n: before.marked |
        after.left[n] = before.left[n] &&
        after.right[n] = before.right[n]
    after.marked = before.marked
}

fact {
    some s1, s2: HeapState |
        clearMarks(h, s1) &&
        mark(s1, root, s2) &&
        setFreeList(s2, hsn)
}