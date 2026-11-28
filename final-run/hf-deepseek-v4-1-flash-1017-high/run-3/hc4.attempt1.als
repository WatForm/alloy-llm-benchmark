sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint in Vertex {}
sig End in Vertex {}

fact Classification {
  no (Joint & End)
  Vertex = Joint + End
}

fact EndConstraints {
  all e: End |
    (no e.left and e.right.left = e) or
    (no e.right and e.left.right = e)
}

fact JointConstraints {
  all j: Joint |
    (j.left.right = j) and
    (j.right.left = j) and
    (j.left != j.right)
}

fact Reachability {
  all v: Vertex |
    (Vertex - v) = (v.^left + v.^right)
}