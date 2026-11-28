sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn extends HeapState {}

one sig root in Node {}

fun reachable[st: HeapState, from: Node]: set Node {
  from + from.*(st.left + st.right)
}

pred clearMarks[b, a: HeapState] {
  no a.marked
  a.left = b.left
  a.right = b.right
}

pred mark[b: HeapState, from: Node, a: HeapState] {
  a.marked = reachable[b, from]
  a.left = b.left
  a.right = b.right
}

pred setFreeList[b, a: HeapState] {
  a.freeList.*(a.left) in Node - b.marked
  all n: Node - b.marked {
    no n.(a.right)
    (some n.(a.left)) implies n.(a.left) in a.freeList.*(a.left)
    n in a.freeList.*(a.left)
  }
  all n: b.marked {
    n.(a.left) = n.(b.left)
    n.(a.right) = n.(b.right)
  }
  a.marked = b.marked
}

fact {
  some h1, h2: HeapState {
    clearMarks[h, h1]
    mark[h1, root, h2]
    setFreeList[h2, hsn]
  }
}