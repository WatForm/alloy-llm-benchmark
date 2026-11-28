sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint, End in Vertex {}

fact PartitionVertices {
  no Joint & End
  Vertex = Joint + End
}

fact EndConstraints {
  all e: End |
    (no e.left and e = e.right.left) or
    (no e.right and e = e.left.right)
}

fact JointConstraints {
  all j: Joint |
    j.left.right = j and
    j.right.left = j and
    j.left != j.right
}

fact ReachabilityConstraints {
  all v: Vertex |
    v.^left + v.^right = Vertex - v and
    v not in v.^left and
    v not in v.^right
}