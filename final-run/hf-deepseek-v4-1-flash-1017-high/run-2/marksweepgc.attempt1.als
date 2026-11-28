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

pred clearMarks [pre, post: HeapState] {
  (no post.marked) and
  (post.left = pre.left) and
  (post.right = pre.right)
}

fun reachable [s: HeapState, n: Node]: set Node {
  n.*(s.left + s.right)
}

pred mark [pre: HeapState, from: Node, post: HeapState] {
  (post.marked = reachable[pre, from]) and
  (post.left = pre.left) and
  (post.right = pre.right)
}

pred setFreeList [pre, post: HeapState] {
  ((post.freeList).*(post.left) in (Node - pre.marked)) and
  (all n: Node | n not in pre.marked implies (
    (no n.(post.right)) and
    (n.(post.left) in (post.freeList).*(post.left)) and
    (n in (post.freeList).*(post.left))
  )) and
  (all n: Node | n in pre.marked implies (
    (n.(post.left) = n.(pre.left)) and
    (n.(post.right) = n.(pre.right))
  )) and
  (post.marked = pre.marked)
}

fact {
  some x, y: HeapState |
    clearMarks[h, x] and mark[x, root, y] and setFreeList[y, hsn]
}