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

pred clearMarks[preState, postState: HeapState] {
  no postState.marked
  postState.left = preState.left
  postState.right = preState.right
}

fun reachable[st: HeapState, start: Node]: set Node {
  start.*(st.left + st.right)
}

pred mark[preState: HeapState, from: Node, postState: HeapState] {
  postState.marked = reachable[preState, from]
  postState.left = preState.left
  postState.right = preState.right
}

pred setFreeList[preState, postState: HeapState] {
  postState.freeList.*(postState.left) in Node - preState.marked
  all n: Node - preState.marked | {
    no n.(postState.right)
    n.(postState.left) in postState.freeList.*(postState.left)
    n in postState.freeList.*(postState.left)
  }
  all n: preState.marked | {
    n.(postState.left) = n.(preState.left)
    n.(postState.right) = n.(preState.right)
  }
  postState.marked = preState.marked
}

fact {
  some disj firstState, secondState: HeapState |
    clearMarks[h, firstState] and
    mark[firstState, root, secondState] and
    setFreeList[secondState, hsn]
}