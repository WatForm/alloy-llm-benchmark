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

ref Vertex_ref : Vertex

relation left_relation {
    Vertex_ref: Vertex -> set Vertex
}

relation right_relation {
    Vertex_ref: Vertex -> set Vertex
}

fact {
    all v : Vertex such that left_relation[v] != []
    implies left_relation[v].size <= 1
}

fact {
    all v : Vertex such that right_relation[v] != []
    implies right_relation[v].size <= 1
}

fact {
    all e : End such that e.left != null
    implies e.left == left_relation[e.right]
}

fact {
    all e : End such that e.right != null
    implies e.right == right_relation[e.left]
}

fact {
    all j : Joint such that j.left != null
    implies j.left != null && j.right != null
}

fact {
    all j : Joint such that j.right != null
    implies j.right != null && j.left != null
}

fact {
    all v : Vertex such that left_relation[v] != null && right_relation[v] != null
    implies left_relation[v] != right_relation[v]
}

fact {
    all v : Vertex
    implies (left_relation[v] | right_relation[v])
        == (v | (select v' in Vertex such that v' != v))
}
```