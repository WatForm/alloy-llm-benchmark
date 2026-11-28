sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact Partition {
  Vertex = Joint + End
}

fact EndRules {
  all e: End |
    (no e.left and e = e.right.left) or
    (no e.right and e = e.left.right)
}

fact JointRules {
  all j: Joint {
    j.left.right = j
    j.right.left = j
    j.left != j.right
  }
}

fact Reachability {
  all v: Vertex {
    Vertex - v = v.^left + v.^right
    v not in v.^left + v.^right
  }
}