sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {
    // For every "Joint":
    // following "left" and then "right" returns to that same element,
    // following "right" and then "left" returns to that same element,
    // its "left" value and its "right" value are different.
    fact {
        left.right = this and right.left = this
        left != right
    }
}

sig End extends Vertex {
    // For every "End":
    // either its "left" value is absent, and the "End" is equal to the "left" value of its "right" value ;
    // or its "right" value is absent, and the "End" is equal to the "right" value of its "left" value.
    fact {
        (left = none and this = right.left) or 
        (right = none and this = left.right)
    }
}

// Non-overlapping subsets
fact {
    no Joint & End
    Vertex = Joint + End
}

// Reachability
fact {
    all v: Vertex | 
        let reachableFromLeft = v.*left - v,
            reachableFromRight = v.*right - v 
        | reachableFromLeft + reachableFromRight = Vertex - v
}