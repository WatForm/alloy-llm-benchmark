sig Vertex {}

sig Joint extends Vertex {}
sig End extends Vertex {}

left: Vertex -> Vertex
right: Vertex -> Vertex

fact {
    Vertex = Joint + End
    Joint & End = none

    all e: End | (e.left = none && e = e.right.left) || (e.right = none && e = e.left.right)

    all j: Joint | j = j.left.right && j = j.right.left && j.left != j.right

    all v: Vertex | v.(left^ + right^) = Vertex - v
}