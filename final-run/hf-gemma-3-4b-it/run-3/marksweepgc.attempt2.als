```alloy
sig Node {
    left: Node
    right: Node
}

sig HeapState {
    left: Node
    right: Node
    marked: Set Node
    freeList: Node
}

relation clearMarks {
    beforeState: HeapState
    afterState: HeapState
    condition: for n in afterState.marked: false & beforeState.left == afterState.left & beforeState.right == afterState.right
}

relation mark {
    beforeState: HeapState
    from: Node
    afterState: HeapState
    condition: afterState.marked = reachable(from, beforeState) & beforeState.left == afterState.left & beforeState.right == afterState.right
}

relation setFreeList {
    beforeState: HeapState
    afterState: HeapState
    condition: all n: Node ((n in reachable(afterState.freeList)) -> (n not in beforeState.marked)) &
    all n: Node (if beforeState.marked.contains(n) then afterState.left(n) == beforeState.left(n) & afterState.right(n) == beforeState.right(n) else true) &
    all n: Node (if beforeState.marked.contains(n) then n in reachable(afterState.freeList) else true)
}

assert reachable {
    heapState: HeapState
    startNode: Node
    result: Set Node
    condition: startNode in result & (startNode.left != null & startNode.left in heapState.marked) -> startNode.left in result & (startNode.right != null & startNode.right in heapState.marked) -> startNode.right in result
}

var h: HeapState
var hsn: HeapState
var root: Node

fact {
    h != null & hsn != null & root != null
    exists(hs1: HeapState) : clearMarks(h, hs1) & hs1 != h
    exists(hs2: HeapState) : mark(h, root, hs2) & hs2 != hsn
    exists(hs3: HeapState) : setFreeList(h, hs3) & hs3 != hsn
}
```