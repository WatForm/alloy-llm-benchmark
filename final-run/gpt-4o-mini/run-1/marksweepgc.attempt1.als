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

fact {
    // Clear marks condition
    all hs1, hs2: HeapState | (clearMarks[hs1, hs2] =>
        (hs2.marked = none) and
        (hs1.left = hs2.left) and
        (hs1.right = hs2.right)
    )
    
    // Mark condition
    all hs1, node: Node, hs2: HeapState | (mark[hs1, node, hs2] =>
        (hs2.marked = reachable[hs1, node]) and
        (hs2.left = hs1.left) and
        (hs2.right = hs1.right)
    )

    // Set free list condition
    all hs1, hs2: HeapState | (setFreeList[hs1, hs2] => 
        // Node not marked in before-state conditions
        all n: Node | (n !in hs1.marked => 
            (n in reachable[hs2, hs2.freeList]) and
            (n.right in none) and
            (n.left in reachable[hs2, hs2.freeList]) and
            (n in reachable[hs2, hs2.freeList])
        ) and
        
        // Node marked in before-state conditions
        all n: Node | (n in hs1.marked => 
            (n.left = hs2.left[n]) and
            (n.right = hs2.right[n])
        ) and
        
        (hs2.marked = hs1.marked)
    )
}

fun reachable(hs: HeapState, n: Node): set Node {
    n + (if some (hs.left[n]) then reachable(hs, hs.left[n]) else none) + (if some (hs.right[n]) then reachable(hs, hs.right[n]) else none)
}

// Constraints
fact {
    some h.hState
    some hsn.hsnState
    
    h.hState != hsn.hsnState
}