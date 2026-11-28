sig Vertex {
    left: lone Vertex,
    right: lone Vertex
}

sig Joint extends Vertex {}

sig End extends Vertex {}

fact jointEndDisjoint {
    no Joint & End
}

fact allVertices {
    Vertex = Joint + End
}

fact endConditions {
    all e: End | 
        (e.left = none && e.right.left = e) or
        (e.right = none && e.left.right = e)
}

fact jointConditions {
    all j: Joint | 
        j.right.left = j and 
        j.left.right = j and 
        j.left != j.right
}

fact reachability {
    all v: Vertex | 
        let leftReach = v.*left - v,
            rightReach = v.*right - v
        | leftReach + rightReach = Vertex - v
}