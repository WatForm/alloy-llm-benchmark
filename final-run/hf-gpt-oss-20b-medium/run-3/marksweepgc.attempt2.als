sig Node {}
sig HeapState {}

left: HeapState -> Node -> lone Node
right: HeapState -> Node -> lone Node
marked: HeapState -> set Node
freeList: HeapState -> lone Node

sig h extends HeapState {}
sig hsn extends HeapState {}
sig root extends Node {}

fact {
    one h
    one hsn
    one root
}

fun reachable[hs: HeapState, start: Node] : set Node {
    start.( (left[hs] + right[hs]).^* )
}

pred clearMarks[A, B: HeapState] {
    B.marked = none
    B.left = A.left
    B.right = A.right
}

pred mark[before: HeapState, from: Node, after: HeapState] {
    after.marked = reachable[before, from]
    after.left = before.left
    after.right = before.right
}

pred setFreeList[before: HeapState, after: HeapState] {
    let leftReachable = after.freeList.( (left[after].^*) ) |
    all n: Node | n in leftReachable implies n not in marked[before]
    all n: Node |
        n not in marked[before] implies (
            right[after][n] = none and
            (left[after][n] = none or left[after][n] in leftReachable) and
            n in leftReachable
        )
    all n: Node |
        n in marked[before] implies (
            left[after][n] = left[before][n] and
            right[after][n] = right[before][n]
        )
    after.marked = before.marked
}

fact {
    some hs1, hs2: HeapState |
        clearMarks[h, hs1] and
        mark[hs1, root, hs2] and
        setFreeList[hs2, hsn]
}