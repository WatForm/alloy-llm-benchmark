abstract sig Vertex {
  left, right: lone Vertex
}

sig Joint, End extends Vertex {}

fact {
  (all e: End |
    ((no e.left) and (e = e.right.left)) or
    ((no e.right) and (e = e.left.right)))
  and
  (all j: Joint |
    (j.left.right = j) and
    (j.right.left = j) and
    (j.left != j.right))
  and
  (all v: Vertex |
    (Vertex - v) = (v.^left + v.^right))
}