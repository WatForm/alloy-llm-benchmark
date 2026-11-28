sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

sig h extends HeapState {}
sig hsn extends HeapState {}

one h
one hsn

one root: Node

fun reachable(hs: HeapState, start: Node): set Node {
  start.( *(hs.left + hs.right) )
}

pred clearMarks(before: HeapState, after: HeapState) {
  after.marked = none
  after.left = before.left
  after.right = before.right
}

pred mark(before: HeapState, from: Node, after: HeapState) {
  after.marked = reachable[before, from]
  after.left = before.left
  after.right = before.right
}

pred setFreeList(before: HeapState, after: HeapState) {
  after.freeList.( *(after.left) ) & before.marked = none
  all n: Node - before.marked |
    n.(after.right) = none &&
    n.(after.left) subset after.freeList.( *(after.left) ) &&
    n in after.freeList.( *(after.left) )
  all n: before.marked |
    n.(after.left) = n.(before.left)
    n.(after.right) = n.(before.right)
  after.marked = before.marked
}

fact {
  some hs1, hs2: HeapState |
    clearMarks[h, hs1] &&
    mark[hs1, root, hs2] &&
    setFreeList[hs2, hsn]
}