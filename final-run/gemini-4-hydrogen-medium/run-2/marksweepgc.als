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

pred clearMarks[s1, s2: HeapState] {
  no s2.marked
  s2.left = s1.left
  s2.right = s1.right
}

fun reachable[hs: HeapState, from: Node]: set Node {
  from.*(hs.left + hs.right)
}

pred mark[s1: HeapState, from: Node, s2: HeapState] {
  s2.marked = reachable[s1, from]
  s2.left = s1.left
  s2.right = s1.right
}

pred setFreeList[s1, s2: HeapState] {
  s2.freeList.*(s2.left) in Node - s1.marked
  all n: Node - s1.marked {
    no n.(s2.right)
    n.(s2.left) in s2.freeList.*(s2.left)
    n in s2.freeList.*(s2.left)
  }
  all n: s1.marked {
    n.(s2.left) = n.(s1.left)
    n.(s2.right) = n.(s1.right)
  }
  s2.marked = s1.marked
}

fact {
  some hs1, hs2: HeapState |
    clearMarks[h, hs1] and
    mark[hs1, root, hs2] and
    setFreeList[hs2, hsn]
}