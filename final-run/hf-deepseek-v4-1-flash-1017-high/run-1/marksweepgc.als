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

pred clearMarks[pre, post: HeapState] {
  post.marked = none
  post.left = pre.left
  post.right = pre.right
}

fun reachable[hs: HeapState, start: Node]: set Node {
  start.*(hs.left + hs.right)
}

pred mark[pre: HeapState, from: Node, post: HeapState] {
  post.marked = reachable[pre, from]
  post.left = pre.left
  post.right = pre.right
}

pred setFreeList[pre, post: HeapState] {
  (post.freeList.*(post.left)) in (Node - pre.marked)
  all n: Node | (n not in pre.marked) implies (
    no n.(post.right) and
    n.(post.left) in (post.freeList.*(post.left)) and
    n in (post.freeList.*(post.left))
  )
  all n: Node | (n in pre.marked) implies (
    n.(post.left) = n.(pre.left) and
    n.(post.right) = n.(pre.right)
  )
  post.marked = pre.marked
}

fact {
  some disj first, second: HeapState |
    clearMarks[h, first] and
    mark[first, root, second] and
    setFreeList[second, hsn]
}