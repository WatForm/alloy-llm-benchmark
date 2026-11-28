```alloy
sig Node {
    left : Node
    right : Node
}

sig HeapState {
    left : Node
    right : Node
    marked : Set Node
    freeList : Node
}

relation clearMarks {
    beforeState : HeapState
    afterState : HeapState {
        marked : Set Node
        left : Node
        right : Node
    }
}

relation mark {
    beforeState : HeapState
    from : Node
    afterState : HeapState {
        marked : Set Node
        left : Node
        right : Node
    }
}

relation setFreeList {
    beforeState : HeapState
    afterState : HeapState {
        freeList : Node
    }
}

assert distinct {
    h : HeapState
    hsn : HeapState
    root : Node
}

fact {
    var h : HeapState
    var hsn : HeapState
    var root : Node
    
    h != hsn
    h != root
    hsn != root
    
    exists(s1 : HeapState) : clearMarks(beforeState = h, afterState = s1)
    exists(s2 : HeapState) : mark(beforeState = s1, from = root, afterState = s2)
    exists(s3 : HeapState) : setFreeList(beforeState = s2, afterState = hsn)
}
```