```alloy
module garbageCollection

sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn extends HeapState {}

one sig root extends Node {}

pred clearMarks[before, after: HeapState] {
  no after.marked
  before.left = after.left
  before.right = after.right
}

fun reachable[s: HeapState, from: Node]: set Node {
  from + from.*(s.left + s.right)
}

pred mark[before: HeapState, from: Node, after: HeapState] {
  after.marked = reachable[before, from]
  after.left = before.left
  after.right = before.right
}

pred setFreeList[before, after: HeapState] {
  all n: after.freeList.*(after.left) |
    n in Node and n not in before.marked

  all n: Node - before.marked {
    no n.(after.right)
    (some n.(after.left) implies n.(after.left) in after.freeList.*(after.left))
    n in after.freeList.*(after.left)
  }

  all n: before.marked {
    n.(after.left) = n.(before.left)
    n.(after.right) = n.(before.right)
  }

  after.marked = before.marked
}

fact {
  some disj s1, s2: HeapState |
    clearMarks[h, s1] and
    mark[s1, root, s2] and
    setFreeList[s2, hsn]
}
```