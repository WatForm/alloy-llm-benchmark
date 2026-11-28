```alloy
sig Vertex {
    left : set Vertex;
    right : set Vertex;
}

sig Joint of Vertex {
    left : Vertex;
    right : Vertex;
}

sig End of Vertex {
    left : Vertex;
    right : Vertex;
}

fact {
    all v : Vertex;
    (v.left | v.right) == (v | (select v' in Vertex such that v' != v))
}

fact {
    all e : End;
    if e.left != null then
        e.left == (select v in Vertex such that v.right == e.right) else
        e.right == (select v in Vertex such that v.left == e.left)
}

fact {
    all j : Joint;
    j.left != null && j.right != null && j.left != j.right
}
```