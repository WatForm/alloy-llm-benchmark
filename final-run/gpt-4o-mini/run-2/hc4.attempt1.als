sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {
    // Constraints for Joint vertices
    // left and right must be different
    // following left then right returns to the same element
    // following right then left returns to the same element
}

sig End extends Vertex {
    // Constraints for End vertices
    // left is absent and End = left of right, or right is absent and End = right of left
}

fact VertexConstraints {
    // Non-overlapping subsets
    no Joint & End
    
    // Every Vertex is either Joint or End
    Vertex = Joint + End
    
    // End constraints
    all e: End | (e.left = none implies e = e.right.left) or (e.right = none implies e = e.left.right)
    
    // Joint constraints
    all j: Joint | j.left != j.right and j.left.right = j and j.right.left = j
    
    // Reachability constraints
    all v: Vertex | 
        (v.left != none implies v.left in Vertex) and
        (v.right != none implies v.right in Vertex) and
        (none in Vertex - {v} implies no v in v.left.*left or v.right.*right)
}