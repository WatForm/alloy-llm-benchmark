```alloy
sig Vertex {
    left : set Vertex
    right : set Vertex
}

sig Joint of Vertex {}
sig End of Vertex {}

reves Joint(v : Vertex) {
    v in End
}

reves End(v : Vertex) {
    v != Vertex
}

reves End(v : End) {
    (left.none /\ right != left) or (right.none /\ left != right)
}

reves Vertex {
    left_reachable : set Vertex
    right_reachable : set Vertex
}

fact {
    all v : Vertex {
        (v in Joint) /\ (v in End) = false
        (v in Joint) \ (v in End)
        v.left_reachable = (v.left + (v.right | v).left_reachable) - {v}
        v.right_reachable = (v.right + (v.left | v).right_reachable) - {v}
        v.left_reachable = (v.right | v).left_reachable
        v.right_reachable = (v.left | v).right_reachable
    }
}
```