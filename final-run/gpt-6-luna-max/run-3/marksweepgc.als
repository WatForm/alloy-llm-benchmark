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

fun reachable[s: HeapState, start: Node]: set Node {
  start.*(s.left + s.right)
}

pred clearMarks[pre, post: HeapState] {
  no post.marked
  pre.left = post.left
  pre.right = post.right
}

pred mark[pre: HeapState, from: Node, post: HeapState] {
  post.marked = reachable[pre, from]
  post.left = pre.left
  post.right = pre.right
}

pred setFreeList[pre, post: HeapState] {
  post.freeList.*(post.left) in (Node - pre.marked)
  all n: (Node - pre.marked) | {
    no n.(post.right)
    n.(post.left) in post.freeList.*(post.left)
    n in post.freeList.*(post.left)
  }
  all n: pre.marked | {
    n.(post.left) = n.(pre.left)
    n.(post.right) = n.(pre.right)
  }
  post.marked = pre.marked
}

fact {
  some first, second: HeapState |
    clearMarks[h, first]
    and mark[first, root, second]
    and setFreeList[second, hsn]
}