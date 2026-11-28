sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint, End in Vertex {}

fact {
  no Joint & End
  Vertex = Joint + End

  all e: End |
    (no e.left and e = e.right.left) or
    (no e.right and e = e.left.right)

  all j: Joint {
    j = j.left.right
    j = j.right.left
    j.left != j.right
  }

  all v: Vertex {
    Vertex - v = v.(^left + ^right)
    v not in v.(^left + ^right)
  }
}