sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint in Vertex {}

sig End in Vertex {}

fact PartitionVertex {
  no Joint & End
  Vertex = Joint + End
}

fact EndConstraint {
  all e: End |
    (no e.left and some e.right and e = e.right.left) or
    (no e.right and some e.left and e = e.left.right)
}

fact JointConstraint {
  all j: Joint |
    j.left.right = j and
    j.right.left = j and
    j.left != j.right
}

fact ReachabilityConstraint {
  all v: Vertex |
    (Vertex - v) = v.^left + v.^right and
    v not in v.^left and
    v not in v.^right
}