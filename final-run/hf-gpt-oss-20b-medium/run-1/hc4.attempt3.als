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
  all j: Joint |
    j.left.right = j and
    j.right.left = j and
    j.left != j.right
}

fact EndSpec {
  all e: End |
    (no e.left and some e.right and e = e.right.left) or
    (no e.right and some e.left and e = e.left.right)
}

fact Connectivity {
  all v: Vertex | Vertex - v = (v.left+) + (v.right+)
}