sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}
one sig root in Node {}

pred clearMarks[b, a: HeapState] {
  no a.marked
  b.left = a.left
  b.right = a.right
}

fun reachable[s: HeapState, start: Node]: set Node {
  start.*(s.left + s.right)
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  a.marked = reachable[b, from]
  a.left = b.left
  a.right = b.right
}

pred setFreeList[b, a: HeapState] {
  a.freeList.*(a.left) in Node - b.marked

  all n: Node - b.marked {
    no n.(a.right)
    n.(a.left) in a.freeList.*(a.left)
    n in a.freeList.*(a.left)
  }

  all n: b.marked {
    n.(a.left) = n.(b.left)
    n.(a.right) = n.(b.right)
  }

  a.marked = b.marked
}

fact {
  some first, second: HeapState |
    clearMarks[h, first] and
    mark[first, root, second] and
    setFreeList[second, hsn]
}