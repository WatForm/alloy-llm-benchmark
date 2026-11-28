abstract sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint extends Vertex {}

sig End extends Vertex {}

fact EndConstraints {
  all e: End |
    (no e.left and e = e.right.left) or
    (no e.right and e = e.left.right)
}

fact JointConstraints {
  all j: Joint {
    j.left.right = j
    j.right.left = j
    j.left != j.right
  }
}

fact Reachability {
  all v: Vertex | Vertex - v = v.^left + v.^right
}