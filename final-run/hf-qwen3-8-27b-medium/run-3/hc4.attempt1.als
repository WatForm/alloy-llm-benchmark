sig Vertex {}

left: Vertex -> Vertex
right: Vertex -> Vertex

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
  all v: Vertex | #v.left <= 1 && #v.right <= 1
  Vertex = Joint + End
  all e: End | (e.left = none && e = e.right.left) || (e.right = none && e = e.left.right)
  all j: Joint | j.left.right = j && j.right.left = j && j.left != j.right
  all v: Vertex | Vertex - v = v.^left + v.^right
}