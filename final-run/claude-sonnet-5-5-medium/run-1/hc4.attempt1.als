abstract sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact EndsCover {
    Vertex = Joint + End
}

fact EndDef {
    all e: End |
        (no e.left and e = e.right.left) or
        (no e.right and e = e.left.right)
}

fact JointDef {
    all j: Joint | {
        j = j.left.right
        j = j.right.left
        j.left != j.right
    }
}

fact Reach {
    all v: Vertex | {
        Vertex - v = v.^left + v.^right
        v not in v.^left
        v not in v.^right
    }
}