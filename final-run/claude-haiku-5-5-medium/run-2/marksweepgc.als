```alloy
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
	pre.left = post.left
	pre.right = post.right
}

fun reachable[s: HeapState, start: Node] : set Node {
	start.*(s.left + s.right)
}

pred mark[pre: HeapState, src: Node, post: HeapState] {
	post.marked = reachable[pre, src]
	post.left = pre.left
	post.right = pre.right
}

pred setFreeList[pre, post: HeapState] {
	all n: post.freeList.*(post.left) | n not in pre.marked
	all n: Node - pre.marked |
		no n.(post.right) and
		(all m: n.(post.left) | m in post.freeList.*(post.left)) and
		n in post.freeList.*(post.left)
	all n: pre.marked |
		n.(post.left) = n.(pre.left) and
		n.(post.right) = n.(pre.right)
	post.marked = pre.marked
}

fact {
	some s1, s2: HeapState |
		clearMarks[h, s1] and
		mark[s1, root, s2] and
		setFreeList[s2, hsn]
}
```