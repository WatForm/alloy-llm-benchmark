sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h in HeapState {}
one sig hsn in HeapState {}
one sig root in Node {}

pred clearMarks[b: HeapState, a: HeapState] {
  (no a.marked) and
  (a.left = b.left) and
  (a.right = b.right)
}

fun reachable[s: HeapState, start: Node]: set Node {
  start.*(s.left + s.right)
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  (a.marked = reachable[b, from]) and
  (a.left = b.left) and
  (a.right = b.right)
}

pred setFreeList[b: HeapState, a: HeapState] {
  (a.freeList.*(a.left) in (Node - b.marked)) and
  (all n: (Node - b.marked) |
    (no n.(a.right)) and
    (n.(a.left) in a.freeList.*(a.left)) and
    (n in a.freeList.*(a.left))) and
  (all n: b.marked |
    (n.(a.left) = n.(b.left)) and
    (n.(a.right) = n.(b.right))) and
  (a.marked = b.marked)
}

fact {
  some s1, s2: HeapState |
    clearMarks[h, s1] and
    mark[s1, root, s2] and
    setFreeList[s2, hsn]
}