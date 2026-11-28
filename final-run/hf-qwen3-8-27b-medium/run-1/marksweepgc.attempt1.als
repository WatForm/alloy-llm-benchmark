open util/none

sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: Node,
    freeList: lone Node
}

sig h extends HeapState {}
sig hsn extends HeapState {}
sig root extends Node {}

fact constraints {
    one h
    one hsn
    one root
}

fun reachable[h: HeapState, n: Node]: Node {
    n.(h.left + h.right)^*
}

pred clearMarks[before: HeapState, after: HeapState] {
    after.marked = none
    before.left = after.left
    before.right = after.right
}

pred mark[before: HeapState, from: Node, after: HeapState] {
    after.marked = reachable[before, from]
    after.left = before.left
    after.right = before.right
}

pred setFreeList[before: HeapState, after: HeapState] {
    after.freeList.(after.left)^* & before.marked = none
    all n: Node - before.marked {
        after.right[n] = none
        after.left[n] in after.freeList.(after.left)^*
        n in after.freeList.(after.left)^*
    }
    all n: before.marked {
        after.left[n] = before.left[n]
        after.right[n] = before.right[n]
    }
    after.marked = before.marked
}

fact main {
    some s1, s2: HeapState {
        clearMarks[h, s1] &&
        mark[s1, root, s2] &&
        setFreeList[s2, hsn]
    }
}