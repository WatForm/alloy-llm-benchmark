sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint, End in Vertex {}

fact {
    no Joint & End
    Vertex = Joint + End
}

fact {
    all e: End |
        (no e.left and e = e.right.left)
        or
        (no e.right and e = e.left.right)
}

fact {
    all j: Joint {
        j.left.right = j
        j.right.left = j
        j.left != j.right
    }
}

fact {
    all v: Vertex |
        Vertex - v = v.(^left + ^right)
}