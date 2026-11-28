sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint, End in Vertex {}

fact Partition {
  no Joint & End
  Vertex = Joint + End
}

fact EndConditions {
  all e: End |
    (no e.left and e = e.right.left) or
    (no e.right and e = e.left.right)
}

fact JointConditions {
  all j: Joint |
    j.left.right = j and
    j.right.left = j and
    j.left != j.right
}

fact Reachability {
  all v: Vertex |
    Vertex - v = v.^left + v.^right
}