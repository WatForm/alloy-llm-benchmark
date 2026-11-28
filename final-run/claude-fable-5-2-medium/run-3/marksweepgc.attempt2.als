sig Node {}

sig HeapState {
  left, right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}

one sig root in Node {}

pred clearMarks[hs, hsAfter: HeapState] {
  no hsAfter.marked
  hsAfter.left = hs.left
  hsAfter.right = hs.right
}

fun reachable[hs: HeapState, n: Node]: set Node {
  n + n.^(hs.left + hs.right)
}

pred mark[hs: HeapState, from: Node, hsAfter: HeapState] {
  hsAfter.marked = reachable[hs, from]
  hsAfter.left = hs.left
  hsAfter.right = hs.right
}

pred setFreeList[hs, hsAfter: HeapState] {
  hsAfter.freeList.*(hsAfter.left) in (Node - hs.marked)
  all n: Node - hs.marked {
    no n.(hsAfter.right)
    n.(hsAfter.left) in hsAfter.freeList.*(hsAfter.left)
    n in hsAfter.freeList.*(hsAfter.left)
  }
  all n: hs.marked {
    n.(hsAfter.left) = n.(hs.left)
    n.(hsAfter.right) = n.(hs.right)
  }
  hsAfter.marked = hs.marked
}

fact {
  some hs1, hs2: HeapState |
    clearMarks[h, hs1] and mark[hs1, root, hs2] and setFreeList[hs2, hsn]
}