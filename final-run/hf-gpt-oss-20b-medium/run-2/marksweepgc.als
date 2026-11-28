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
  let edges = left[s] + right[s] in start . edges^*
}

fun leftReach[s: HeapState, start: Node]: set Node {
  start . (left[s])^*
}

pred clearMarks[b, a: HeapState] {
  a.marked = none
  left[b] = left[a]
  right[b] = right[a]
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  a.marked = reachable[b, from]
  left[b] = left[a]
  right[b] = right[a]
}

pred setFreeList[b, a: HeapState] {
  let free = a.freeList |
    let reachFree = (if free != none then leftReach[a, free] else none) |
      all n: Node | n in reachFree implies n not in b.marked
      all n: Node | n not in b.marked implies
        (a.right[n] = none
         and (a.left[n] = none or (some t: Node | t in a.left[n] and t in reachFree))
         and n in reachFree)
      all n: Node | n in b.marked implies (a.left[n] = b.left[n] and a.right[n] = b.right[n])
      a.marked = b.marked
}

fact {
  one h
  one hsn
  one root
  some st1, st2: HeapState |
    clearMarks[h, st1]
    mark[st1, root, st2]
    setFreeList[st2, hsn]
}