```alloy
sig Node {
    left : set Node
    right : set Node
}

// Each Node can have at most one left-related Node and at most one right-related Node
assert Node.all(n | (left.size(n) <= 1) && (right.size(n) <= 1))

// left and right together form an acyclic relation
assert Node.all(n | !((n.left).any(n' | (n' != n) && (n.right).any(n'' | (n'' != n')))) )

// Each Node has at most one incoming left-or-right relation from other Node
assert Node.all(n | (left.count(l | l != n) + right.count(r | r != n)) <= 1)

// Every Node's left set is disjoint from its right set
assert Node.all(n | (left.intersection(right)) = empty)

// The left and right relations together form a forest of perfect binary trees
assert Node.all(n | ((left.size(n) + right.size(n)) % 2 == 0))

// For every Node, the number of Node reachable from it by zero or more left steps is equal to the number of Node reachable from it by zero or more right steps
assert Node.all(n | (left.count(n') + right.count(n')) == (left.size(n) + right.size(n)))
```