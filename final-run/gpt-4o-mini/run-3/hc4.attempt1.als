sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {
    // Ensures the left and right values are distinct
    fact distinctLeftRight {
        left != right
    }

    // Following left then right returns to the same element
    fact jointReturn {
        right.left = this
    }

    // Following right then left returns to the same element
    fact jointReturnReverse {
        left.right = this
    }
}

sig End extends Vertex {
    // End conditions based on the left and right values
    fact endConditions {
        (left = none && right.left = this) or
        (right = none && left.right = this)
    }
}

// Define the disjointness of Joint and End
fact jointEndDisjoint {
    no Joint & End
}

// Every Vertex is either a Joint or an End
fact allVertices {
    Vertex = Joint + End
}

// Reachability condition
fact reachability {
    all v: Vertex | 
        let leftReach = v.*left - v,
            rightReach = v.*right - v
        | leftReach + rightReach = Vertex - v
}