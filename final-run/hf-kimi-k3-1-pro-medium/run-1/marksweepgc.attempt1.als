sig Node {}

sig HeapState {
    left: Node -> lone Node,
    right: Node -> lone Node,
    marked: set Node,
    freeList: lone Node
}

one sig h, hsn in HeapState {}

one sig root in Node {}

pred clearMarks[h1, h2: HeapState] {
    no h2.marked
    h2.left = h1.left
    h2.right = h1.right
}

fun reachable[state: HeapState, start: Node]: set Node {
    start.*(state.left + state.right)
}

pred mark[h1: HeapState, from: Node, h2: HeapState] {
    h2.marked = reachable[h1, from]
    h2.left = h1.left
    h2.right = h1.right
}

pred setFreeList[h1, h2: HeapState] {
    let free = h2.freeList.*(h2.left) {
        free in Node - h1.marked
        all n: Node - h1.marked {
            no h2.right[n]
            h2.left[n] in free
            n in free
        }
        all n: h1.marked {
            h2.left[n] = h1.left[n]
            h2.right[n] = h1.right[n]
        }
        h2.marked = h1.marked
    }
}

fact {
    some h1, h2: HeapState {
        clearMarks[h, h1]
        mark[h1, root, h2]
        setFreeList[h2, hsn]
    }
}