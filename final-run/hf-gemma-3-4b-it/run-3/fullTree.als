```alloy
sig Node {
    left : set Node
    right : set Node
}

sort BinaryTree

struct PerfectBinaryTree {
    root : Node
    left_subtree : set PerfectBinaryTree
    right_subtree : set PerfectBinaryTree
}

ref BinaryTree {
    node : Node
}

anti conj {
    n : Node
    left_size : {n.left}
    right_size : {n.right}

    left_size.size() <= 1
    right_size.size() <= 1

    for l in left_size :
        l.left_size.size() <= 1
        l.right_size.size() <= 1
    
    for r in right_size :
        r.left_size.size() <= 1
        r.right_size.size() <= 1

    left_size.intersect(right_size) = empty

    for n1 in n.left + n.right :
        let children = n1.left + n1.right
        
        let reachable_left = count (b : BinaryTree where b.node == n1)
        let reachable_right = count (b : BinaryTree where b.node == n1)

        reachable_left == reachable_right
    }
```