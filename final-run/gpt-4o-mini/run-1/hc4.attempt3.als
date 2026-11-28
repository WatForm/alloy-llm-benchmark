sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {
    fact {
        left.right = this
        right.left = this
        left != right
    }
}

sig End extends Vertex {
    fact {
        (left = none and this = right.left) or 
        (right = none and this = left.right)
    }
}

fact {
    no Joint & End
    Vertex = Joint + End
    
    all v: Vertex |
        let reachableFromLeft = v.*left - v,
            reachableFromRight = v.*right - v 
        | reachableFromLeft + reachableFromRight = Vertex - v
}