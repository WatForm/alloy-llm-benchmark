sig Vertex { left, right: Vertex }

sig Joint extends Vertex {}
sig End extends Vertex {}

fact {
    Vertex = Joint + End
    Joint & End = none
    all v: Vertex | #v.left <= 1 && #v.right <= 1
    all e: End | (e.left = none && e = e.right.left) || (e.right = none && e = e.left.right)
    all j: Joint | j = j.left.right && j = j.right.left && j.left != j.right
    all v: Vertex | Vertex - v = v.(left^ + right^)
}