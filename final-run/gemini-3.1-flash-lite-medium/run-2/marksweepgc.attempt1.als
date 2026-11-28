sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}
one sig root in Node {}

pred clearMarks[before: HeapState, after: HeapState] {
  no after.marked
  all n: Node | after.left[n] = before.left[n]
  all n: Node | after.right[n] = before.right[n]
}

fun reachable[s: HeapState, start: Node]: set Node {
  start.*({n1: Node, n2: Node | n2 in s.left[n1] or n2 in s.right[n1]})
}

pred mark[before: HeapState, from: Node, after: HeapState] {
  after.marked = reachable[before, from]
  all n: Node | after.left[n] = before.left[n]
  all n: Node | after.right[n] = before.right[n]
}

fun reachableFromFreeList[s: HeapState]: set Node {
  s.freeList.*({n1: Node, n2: Node | n2 in s.left[n1]})
}

pred setFreeList[before: HeapState, after: HeapState] {
  all n: reachableFromFreeList[after] | n not in before.marked
  all n: Node - before.marked | {
    no after.right[n]
    all next: after.left[n] | next in reachableFromFreeList[after]
    n in reachableFromFreeList[after]
  }
  all n: before.marked | {
    after.left[n] = before.left[n]
    after.right[n] = before.right[n]
  }
  after.marked = before.marked
}

fact {
  some h1, h2: HeapState | clearMarks[h, h1] and mark[h1, root, h2] and setFreeList[h2, hsn]
}