```alloy
sig Node {
    left : set Node
    right : set Node
}

anti conj {
    n : Node
    left_count : {n.left}
    right_count : {n.right}

    n.left.size() <= 1
    n.right.size() <= 1

    for k in n.left :
        k.left.size() <= 1
        k.right.size() <= 1

    n.left.intersect(n.right) = empty
    
    n.left.size() == n.right.size()
}
```