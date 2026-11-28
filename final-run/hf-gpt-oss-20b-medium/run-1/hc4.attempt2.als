module VertexModel

sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact Partition {
  Vertex = Joint + End
  Joint & End = none
}

fact JointSpec {
  all j: Joint | j.left != none and j.right != none and
           j.left.right = j and
           j.right.left = j and
           j.left != j.right
}

fact EndSpec {
  all e: End | ((e.left = none and e.right != none and e = e.right.left) or
                (e.right = none and e.left != none and e = e.left.right))
}

fact Connectivity {
  all v: Vertex | Vertex - v = (v.left+) + (v.right+)
}