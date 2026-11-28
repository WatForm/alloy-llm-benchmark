abstract sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint extends Vertex {}

sig End extends Vertex {}

fact VertexPartition {
  all v: Vertex | v in Joint or v in End
}

fact Disjoint {
  all j: Joint | no j & End
}

fact EndConstraints {
  all e: End |
    (no e.left and some e.right and e = e.right.left) or
    (no e.right and some e.left and e = e.left.right)
}

fact JointConstraints {
  all j: Joint |
    some j.left and some j.right and
    j.left.right = j and
    j.right.left = j and
    j.left != j.right
}

fact Reachability {
  all v: Vertex |
    (Vertex - v) = ((v.*left - v) + (v.*right - v))
}