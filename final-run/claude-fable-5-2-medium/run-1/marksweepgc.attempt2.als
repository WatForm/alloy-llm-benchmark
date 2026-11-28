sig Node {}

sig HeapState {
  left, right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}

one sig root extends Node {}

pred clearMarks[hs, hs2: HeapState] {
  no hs2.marked
  hs2.left = hs.left
  hs2.right = hs.right
}

fun reachable[hs: HeapState, n: Node]: set Node {
  n + n.^(hs.left + hs.right)
}

pred mark[hs: HeapState, from: Node, hs2: HeapState] {
  hs2.marked = reachable[hs, from]
  hs2.left = hs.left
  hs2.right = hs.right
}

pred setFreeList[hs, hs2: HeapState] {
  (hs2.freeList).*(hs2.left) in (Node - hs.marked)
  all n: Node |
    (n not in hs.marked) => {
      no n.(hs2.right)
      n.(hs2.left) in (hs2.freeList).*(hs2.left)
      n in (hs2.freeList).*(hs2.left)
    } else {
      n.(hs2.left) = n.(hs.left)
      n.(hs2.right) = n.(hs.right)
    }
  hs2.marked = hs.marked
}

fact {
  some hs1, hs2: HeapState |
    clearMarks[h, hs1] and mark[hs1, root, hs2] and setFreeList[hs2, hsn]
}