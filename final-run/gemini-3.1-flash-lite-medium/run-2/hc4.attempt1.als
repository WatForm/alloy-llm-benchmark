abstract sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
  Vertex = Joint + End
}

fact {
  all e: End | (no e.left and e = e.right.left) or (no e.right and e = e.left.right)
}

fact {
  all j: Joint | j.left.right = j and j.right.left = j and j.left != j.right
}

fact {
  all v1, v2: Vertex | v1 != v2 <=> (v2 in v1.^left or v2 in v1.^right)
}