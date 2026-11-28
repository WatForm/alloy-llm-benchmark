```alloy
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

pred clearMarks[before, after: HeapState] {
	no after.marked
	before.left = after.left
	before.right = after.right
}

fun reachable[s: HeapState, start: Node] : set Node {
	start.*(s.left + s.right)
}

pred mark[before: HeapState, from: Node, after: HeapState] {
	after.marked = reachable[before, from]
	after.left = before.left
	after.right = before.right
}

pred setFreeList[before, after: HeapState] {
	-- every node reachable from the freeList via left steps is not marked in before
	(after.freeList.*(after.left)) & before.marked = none
	-- every unmarked node
	all n: Node - before.marked |
		no n.(after.right) and
		(all m: n.(after.left) | m in after.freeList.*(after.left)) and
		n in after.freeList.*(after.left)
	-- every marked node keeps its left and right successors
	all n: before.marked |
		n.(after.left) = n.(before.left) and
		n.(after.right) = n.(before.right)
	-- marked set unchanged
	after.marked = before.marked
}

fact {
	some s1, s2: HeapState |
		clearMarks[h, s1] and
		mark[s1, root, s2] and
		setFreeList[s2, hsn]
}
```