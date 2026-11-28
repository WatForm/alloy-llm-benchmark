sig Node {}

sig HeapState {
  left, right : Node -> lone Node,
  marked : set Node,
  freeList : lone Node
}

one sig h, hsn in HeapState {}

one sig root extends Node {}

pred clearMarks [hsBefore, hsAfter : HeapState] {
  no hsAfter.marked
  hsAfter.left = hsBefore.left
  hsAfter.right = hsBefore.right
}

fun reachable [hs : HeapState, n : Node] : set Node {
  n + n.^(hs.left + hs.right)
}

pred mark [hsBefore : HeapState, from : Node, hsAfter : HeapState] {
  hsAfter.marked = reachable[hsBefore, from]
  hsAfter.left = hsBefore.left
  hsAfter.right = hsBefore.right
}

pred setFreeList [hsBefore, hsAfter : HeapState] {
  (hsAfter.freeList).*(hsAfter.left) in (Node - hsBefore.marked)
  all n : Node - hsBefore.marked {
    no n.(hsAfter.right)
    n.(hsAfter.left) in (hsAfter.freeList).*(hsAfter.left)
    n in (hsAfter.freeList).*(hsAfter.left)
  }
  all n : hsBefore.marked {
    n.(hsAfter.left) = n.(hsBefore.left)
    n.(hsAfter.right) = n.(hsBefore.right)
  }
  hsAfter.marked = hsBefore.marked
}

fact {
  some hs1, hs2 : HeapState |
    clearMarks[h, hs1] and mark[hs1, root, hs2] and setFreeList[hs2, hsn]
}