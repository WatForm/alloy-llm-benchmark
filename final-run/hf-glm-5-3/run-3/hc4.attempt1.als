sig Vertex {
  left, right: lone Vertex
}

abstract sig Vertex {}

Wait, that is invalid. Correcting:

```
abstract sig Vertex {
  left: lone Vertex,
  right: lone Vertex
}

sig Joint, End extends Vertex {}

fact EndConstraint {
  all e: End |
    (no e.left and e = e.right.left)
    or
    (no e.right and e = e.left.right)
}

fact JointConstraint {
  all j: Joint |
    (j.left.right = j)
    and (j.right.left = j)
    and (j.left != j.right)
}

fact ReachabilityConstraint {
  all v: Vertex |
    (Vertex - v = v.^left + v.^right)
    and (v not in v.^left)
    and (v not in v.^right)
}
```