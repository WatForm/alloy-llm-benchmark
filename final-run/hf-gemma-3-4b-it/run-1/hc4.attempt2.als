```alloy
sig Vertex {
    left : set Vertex
    right : set Vertex
}

sig Joint of Vertex {
    left : Vertex
    right : Vertex
}

sig End of Vertex {
    left : Vertex
    right : Vertex
}

pred no_self_loop {
    all v : Vertex | v.left != v
}

pred left_right_joint {
    all j : Joint |
    j.left != j.right and
    j.left in Vertex and
    j.right in Vertex
}

pred right_left_joint {
    all j : Joint |
    j.left != j.right and
    j.right in Vertex and
    j.left in Vertex
}

pred end_left_absent {
    all e : End |
    e.left != e.right
}

pred end_right_absent {
    all e : End |
    e.right != e.left
}

pred end_relationship {
    all e : End |
    (e.left != e.right) implies ((e.left == e.right.left) or (e.right == e.left.right))
}

pred reachable {
    all v : Vertex |
    (v.left) in Vertex and
    (v.right) in Vertex implies
    (v.left) in reachable_from_v or (v.right) in reachable_from_v
}

pred reachable_from_v {
    all v : Vertex |
    v != Vertex.self implies
    reachable v
}

pred disjoint_sets {
    all v : Vertex |
    v in Joint or v in End
}
```