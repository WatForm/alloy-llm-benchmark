abstract sig Vertex {
    left: lone Vertex
    right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact Subsets {
    all v: Vertex | v in Joint or v in End
    all j: Joint, e: End | j != e
}

fact EndConstraint {
    all e: End |
        (no e.left and some e.right and e.right.left = e) or
        (no e.right and some e.left and e.left.right = e)
}

fact JointConstraint {
    all j: Joint |
        some j.left and
        some j.right and
        j.left.right = j and
        j.right.left = j and
        j.left != j.right
}

fact Reachability {
    all v: Vertex |
        let lR = v.left+ |
        let rR = v.right+ |
        (lR + rR) = Vertex - v
}