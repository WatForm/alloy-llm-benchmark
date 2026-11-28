sig Vertex {
    left: Vertex,
    right: Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
    Joint & End = none
}

fact {
    Vertex = Joint + End
}

fact {
    all v: Vertex | #v.left <= 1 && #v.right <= 1
}

fact {
    all e: End | (e.left = none && e = e.right.left) || (e.right = none && e = e.left.right)
}

fact {
    all j: Joint | j.left.right = j && j.right.left = j && j.left != j.right
}

fact {
    all v: Vertex | (Vertex - v) = (v.^left + v.^right - v)
}

fact {
    all v: Vertex | v !in v.^left && v !in v.^right
}