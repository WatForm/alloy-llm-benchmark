```alloy
sig Node {
    left: Node
    right: Node
}

sig HeapState {
    left: Node
    right: Node
    marked: set Node
    freeList: Node
}

relation clearMarks {
    before: HeapState
    after: HeapState
    condition: (!marked(after) & (left(before) == left(after)))
}

relation mark {
    before: HeapState
    from: Node
    after: HeapState
    condition: (marked(after) == reachable(from, before) & left(before) == left(after) & right(before) == right(after))
}

relation setFreeList {
    before: HeapState
    after: HeapState
    condition: (forall n: Node, reachable(n, after.freeList) -> !marked(before)) &
                 (forall n: Node, !marked(before) -> (no right(n) in after) & (left_successor(n, after) in reachable(n, after.freeList)) & (n in reachable(n, after.freeList))) &
                 (forall n: Node, marked(before) -> (left_successor(n, after) == left_successor(n, before)) & (right_successor(n, after) == right_successor(n, before))) &
                 (marked(after) == marked(before))
}

assert reachable {
    start: Node
    heapState: HeapState
    condition: start in reachable(start, heapState)
}

var h: HeapState
var hsn: HeapState
var root: Node

assert h.left == h.right == null
assert hsn.left == hsn.right == null

exists h : h in {h}
exists hsn : hsn in {hsn}
exists root : root in {Node}

assert two_heap_states {
    hs1: HeapState
    hs2: HeapState
    condition: (clearMarks(hs1, h) & mark(hs1, root, hs2) & setFreeList(hs1, hs2))
}
```