sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h, hsn in HeapState {}

one sig root in Node {}

pred clearMarks(s, s': HeapState) {
    no s'.marked
    s'.left = s.left
    s'.right = s.right
}

fun reachable(state: HeapState, start: Node): set Node {
    start.*(state.left + state.right)
}

pred mark(s: HeapState, from: Node, s': HeapState) {
    s'.marked = reachable[s, from]
    s'.left = s.left
    s'.right = s.right
}

pred setFreeList(s, s': HeapState) {
    s'.freeList.*(s'.left) in Node - s.marked

    all n: Node - s.marked {
        no n.(s'.right)
        n.(s'.left) in s'.freeList.*(s'.left)
        n in s'.freeList.*(s'.left)
    }

    all n: s.marked {
        n.(s'.left) = n.(s.left)
        n.(s'.right) = n.(s.right)
    }

    s'.marked = s.marked
}

fact {
    some first, second: HeapState {
        clearMarks[h, first]
        mark[first, root, second]
        setFreeList[second, hsn]
    }
}