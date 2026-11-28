sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {}

sig End extends Vertex {}

fact VertexConstraints {
    // Non-overlapping subsets
    no Joint & End

    // Every Vertex is either Joint or End
    Vertex = Joint + End

    // End constraints
    all e: End | 
        (e.left = none implies e = e.right.left) or 
        (e.right = none implies e = e.left.right)

    // Joint constraints
    all j: Joint | 
        j.left != j.right and 
        j.left.right = j and 
        j.right.left = j

    // Reachability constraints
    all v: Vertex | 
        (v.left != none implies v.left in Vertex) and 
        (v.right != none implies v.right in Vertex) and 
        no v in v.left.*left and 
        no v in v.right.*right
}