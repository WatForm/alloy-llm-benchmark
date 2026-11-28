sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn extends HeapState {}

one sig root extends Node {}

pred clearMarks[pre, post: HeapState] {
  no post.marked
  pre.left = post.left
  pre.right = post.right
}

fun reachable[s: HeapState, from: Node]: set Node {
  from + from.*(s.left + s.right)
}

pred mark[pre: HeapState, from: Node, post: HeapState] {
  post.marked = reachable[pre, from]
  post.left = pre.left
  post.right = pre.right
}

pred setFreeList[pre, post: HeapState] {
  all n: post.freeList.*(post.left) |
    n in Node and n not in pre.marked

  all n: Node - pre.marked {
    no n.(post.right)
    (some n.(post.left) implies n.(post.left) in post.freeList.*(post.left))
    n in post.freeList.*(post.left)
  }

  all n: pre.marked {
    n.(post.left) = n.(pre.left)
    n.(post.right) = n.(pre.right)
  }

  post.marked = pre.marked
}

fact {
  some disj s1, s2: HeapState |
    clearMarks[h, s1] and
    mark[s1, root, s2] and
    setFreeList[s2, hsn]
}