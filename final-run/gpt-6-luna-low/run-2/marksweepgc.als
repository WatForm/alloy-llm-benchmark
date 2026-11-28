sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

sig h in HeapState {}
sig hsn in HeapState {}

one sig root extends Node {}

fact {
  one h
  one hsn
}

pred clearMarks[before, after: HeapState] {
  no after.marked
  after.left = before.left
  after.right = before.right
}

fun reachable[s: HeapState, origin: Node]: set Node {
  origin.*(s.left + s.right)
}

pred mark[before: HeapState, from: Node, after: HeapState] {
  after.marked = reachable[before, from]
  after.left = before.left
  after.right = before.right
}

pred setFreeList[before, after: HeapState] {
  after.freeList.*(after.left) in Node - before.marked

  all n: Node - before.marked | {
    no n.(after.right)
    n.(after.left) in after.freeList.*(after.left)
    n in after.freeList.*(after.left)
  }

  all n: before.marked | {
    n.(after.left) = n.(before.left)
    n.(after.right) = n.(before.right)
  }

  after.marked = before.marked
}

fact {
  some first, second: HeapState |
    clearMarks[h, first] and
    mark[first, root, second] and
    setFreeList[second, hsn]
}