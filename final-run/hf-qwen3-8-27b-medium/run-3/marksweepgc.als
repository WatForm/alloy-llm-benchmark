sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig root extends Node {}
one sig h extends HeapState {}
one sig hsn extends HeapState {}

fun reachable(hs: HeapState, start: Node): Node {
    start * (hs.left + hs.right)*
}

fun freeListReach(hs: HeapState): Node {
    hs.freeList * hs.left*
}

pred clearMarks(before: HeapState, after: HeapState) {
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