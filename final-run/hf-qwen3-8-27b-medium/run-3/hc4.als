sig Vertex { left: Vertex, right: Vertex }

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
  Vertex = Joint + End
  Joint & End = none
  all e: End |
    (e.left = e && e = e.right.left) ||
    (e.right = e && e = e.left.right)
  all j: Joint |
    j.left.right = j && j.right.left = j && j.left != j.right
  all v: Vertex |
    Vertex - v = (v.*left + v.*right) - v
}