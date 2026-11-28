sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

sig h extends HeapState {}

sig hsn extends HeapState {}

sig root extends Node {}

fun reachable[s: HeapState, start: Node]: set Node {
  let g = left[s] + right[s] in start . g^*
}

fun leftReach[s: HeapState, start: Node]: set Node {
  let g = left[s] in start . g^*
}

pred clearMarks[b, a: HeapState] {
  a.marked = none &&
  left[b] = left[a] &&
  right[b] = right[a]
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  a.marked = reachable[b, from] &&
  left[b] = left[a] &&
  right[b] = right[a]
}

pred setFreeList[b, a: HeapState] {
  let free = a.freeList, reachFree = (if free != none then leftReach[a, free] else none) |
    ( all n: Node | n in reachFree implies n not in b.marked ) &&
    ( all n: Node | n not in b.marked implies
        (a.right[n] = none &&
         (a.left[n] = none || a.left[n] in reachFree) &&
         n in reachFree) ) &&
    ( all n: Node | n in b.marked implies
        a.left[n] = b.left[n] && a.right[n] = b.right[n] ) &&
    ( a.marked = b.marked )
}

fact {
  one h
  one hsn
  one root
  some st1, st2: HeapState |
    clearMarks[h, st1] &&
    mark[st1, root, st2] &&
    setFreeList[st2, hsn]
}