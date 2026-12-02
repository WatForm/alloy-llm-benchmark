```alloy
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

pred clearMarks[before, after: HeapState] {
  no after.marked
  before.left = after.left
  before.right = after.right
}

fun reachable[s: HeapState, start: Node]: set Node {
  start.*(s.left + s.right)
}

pred mark[before: HeapState, fromNode: Node, after: HeapState] {
  after.marked = reachable[before, fromNode]
  after.left = before.left
  after.right = before.right
}

pred setFreeList[before, after: HeapState] {
  all n: after.freeList.*(after.left) | n in Node and n not in before.marked
  all n: Node - before.marked | {
    no n.(after.right)
    let s = n.(after.left) | (no s or s in after.freeList.*(after.left))
    n in after.freeList.*(after.left)
  }
  all n: before.marked | {
    n.(after.left) = n.(before.left)
    n.(after.right) = n.(before.right)
  }
  after.marked = before.marked
}

fact {
  some s1, s2: HeapState |
    clearMarks[h, s1] and
    mark[s1, root, s2] and
    setFreeList[s2, hsn]
}
```