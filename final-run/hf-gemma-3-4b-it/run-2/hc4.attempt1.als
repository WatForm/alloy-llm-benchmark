```alloy
sig Vertex {
    left : set Vertex
    right : set Vertex
}

sig Joint of Vertex {}
sig End of Vertex {}

reves Joint(v : Vertex) {
    left != right
}

reves End(v : Vertex) {
    left.none | right.none
}

reves End(v : End) {
    if left.none then right != left else right != left
}

reves Vertex {
    reachable : set Vertex
}

fact {
    all v : Vertex {
        reachable = (left | right) - {v}
    }
}
```