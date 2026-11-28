abstract sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
    all e: End | (no e.left and e.right.left = e) or (no e.right and e.left.right = e)
    all j: Joint | (j.left.right = j) and (j.right.left = j) and (j.left != j.right)
    all v: Vertex | (v not in v.^left) and (v not in v.^right) and (Vertex - v = { u: Vertex | u in v.^left or u in v.^right })
}