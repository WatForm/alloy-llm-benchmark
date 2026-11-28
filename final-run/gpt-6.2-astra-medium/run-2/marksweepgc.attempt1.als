sig Node {}

sig HeapState {
  left: Node -> lone Node,
  right: Node -> lone Node,
  marked: set Node,
  freeList: lone Node
}

one sig h, hsn in HeapState {}
one sig root in Node {}

pred clearMarks[pre, post: HeapState] {
  no post.marked
  post.left = pre.left
  post.right = pre.right
}

fun reachable[s: HeapState, from: Node]: set Node {
  from.*(s.left + s.right)
}

pred mark[pre: HeapState, from: Node, post: HeapState] {
  post.marked = reachable[pre, from]
  post.left = pre.left
  post.right = pre.right
}

pred setFreeList[pre, post: HeapState] {
  let listed = (post.freeList).*(post.left) | {
    listed in (Node - pre.marked)
    all n: Node - pre.marked | {
      no n.(post.right)
      n.(post.left) in listed
      n in listed
    }
  }
  all n: pre.marked | {
    n.(post.left) = n.(pre.left)
    n.(post.right) = n.(pre.right)
  }
  post.marked = pre.marked
}

fact {
  some s1, s2: HeapState | {
    clearMarks[h, s1]
    mark[s1, root, s2]
    setFreeList[s2, hsn]
  }
}