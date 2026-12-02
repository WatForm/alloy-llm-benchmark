sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}

one sig root in Node {}

pred clearMarks[bf, af: HeapState] {
  no af.marked
  bf.left = af.left
  bf.right = af.right
}

fun reachable[s: HeapState, start: Node]: set Node {
  start.*(s.left + s.right)
}

pred mark[bf: HeapState, src: Node, af: HeapState] {
  af.marked = reachable[bf, src]
  af.left = bf.left
  af.right = bf.right
}

pred setFreeList[bf, af: HeapState] {
  af.freeList.*(af.left) in Node - bf.marked
  all n: Node - bf.marked |
    no n.(af.right) and
    (all s: n.(af.left) | s in af.freeList.*(af.left)) and
    n in af.freeList.*(af.left)
  all n: bf.marked |
    n.(af.left) = n.(bf.left) and
    n.(af.right) = n.(bf.right)
  af.marked = bf.marked
}

fact {
  some s1, s2: HeapState |
    clearMarks[h, s1] and
    mark[s1, root, s2] and
    setFreeList[s2, hsn]
}