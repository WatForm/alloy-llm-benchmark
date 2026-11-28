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

pred clearMarks(before: HeapState, after: HeapState) {
    after.marked = set {} and
    before.left = after.left and
    before.right = after.right
}

fun reachable(h: HeapState, start: Node): set Node {
    start + (if h.left[start] != none then reachable(h, h.left[start]) else set {})
           + (if h.right[start] != none then reachable(h, h.right[start]) else set {})
}

pred mark(before: HeapState, from: Node, after: HeapState) {
    after.marked = reachable(before, from) and
    after.left = before.left and
    after.right = before.right
}

pred setFreeList(before: HeapState, after: HeapState) {
    all n: Node | 
        (n in reachable(after, after.freeList) implies n !in before.marked) and
        (n !in before.marked implies
            after.right[n] = none and
            (after.left[n] in reachable(after, after.freeList) implies
            after.left[n] !in before.marked) and
            n in reachable(after, after.freeList)) and
        (n in before.marked implies
            after.left[n] = before.left[n] and
            after.right[n] = before.right[n]) and
        after.marked = before.marked
}

fact {
    some HeapState1, HeapState2: HeapState | 
    clearMarks(h, HeapState1) and 
    mark(HeapState1, root, HeapState2) and 
    setFreeList(HeapState2, hsn)
}