sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h, hsn {}
one sig root: Node {}

fact clearMarks {
    all hs1, hs2: HeapState |
        hs2 in HeapState implies 
            (hs2.marked = none) and 
            (hs1.left = hs2.left) and 
            (hs1.right = hs2.right)
}

fun reachable(hs: HeapState, start: Node): set Node {
    start + (if hs.left[start] != none then reachable(hs, hs.left[start]) else none) +
    (if hs.right[start] != none then reachable(hs, hs.right[start]) else none)
}

fact mark {
    all hs1, hs2: HeapState, from: Node |
        from in Node and 
        hs1 in HeapState and 
        hs2 in HeapState implies
            (hs2.marked = reachable(hs1, from)) and 
            (hs2.left = hs1.left) and 
            (hs2.right = hs1.right)
}

fact setFreeList {
    all hs1, hs2: HeapState |
        hs1 in HeapState and 
        hs2 in HeapState implies 
            (all n: Node | 
                n in hs2.freeList.*left implies
                n !in hs1.marked) and 
            (all n: Node | 
                n !in hs1.marked implies 
                (no hs2.right[n]) and 
                (hs2.left[n] in Node implies 
                    hs2.freeList.*left in reachable(hs2, hs2.freeList)) and 
                (n in reachable(hs2, hs2.freeList))) and 
            (all n: Node | 
                n in hs1.marked implies 
                (hs2.left[n] = hs1.left[n]) and 
                (hs2.right[n] = hs1.right[n])) and 
            (hs2.marked = hs1.marked)
}

fact {
    some hs1: HeapState | 
        clearMarks[h, hs1] and 
        mark[hs1, root] and 
        setFreeList[hs1, hsn]
}