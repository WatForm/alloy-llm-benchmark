sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h in HeapState {}
one sig hsn in HeapState {}
one sig root extends Node {}

pred clearMarks[b, a: HeapState] {
  no a.marked
  a.left = b.left
  a.right = b.right
}

fun reachable[state: HeapState, start: Node]: set Node {
  start.*(state.left + state.right)
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  a.marked = reachable[b, from]
  a.left = b.left
  a.right = b.right
}

pred setFreeList[b, a: HeapState] {
  a.freeList.*(a.left) in Node - b.marked

  all n: Node - b.marked |
    no n.(a.right)
    and n.(a.left) in a.freeList.*(a.left)
    and n in a.freeList.*(a.left)

  all n: b.marked |
    n.(a.left) = n.(b.left)
    and n.(a.right) = n.(b.right)

  a.marked = b.marked
}

fact {
  some first, second: HeapState |
    clearMarks[h, first]
    and mark[first, root, second]
    and setFreeList[second, hsn]
}