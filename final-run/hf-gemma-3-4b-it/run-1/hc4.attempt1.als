```alloy
sig Vertex {
    left : set Vertex
    right : set Vertex
}

sig Joint of Vertex {
    left : Vertex
    right : Vertex
}

sig End of Vertex {
    left : Vertex
    right : Vertex
}

var prev : Vertex
agree prev {
    if it in Vertex then
        it = self
    else
        false
}

fact {
    all v : Vertex | (v.left).right = v.right | (v.right).left = v.left
}

fact {
    all j : Joint | (j.left).right = j.right | (j.right).left = j.left
}

fact {
    all v : Vertex |
    (v.left).right = v.right | (v.right).left = v.left ==>
    (v.left).right in (Vertex - {v}) | (v.right).left in (Vertex - {v})
}

fact {
    all v : Vertex | v != prev
    then
        (v.left) in (Vertex - {v}) or (v.right) in (Vertex - {v})
}
```