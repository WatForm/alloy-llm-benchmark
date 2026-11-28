sig Vertex {
	left: lone Vertex,
	right: lone Vertex
}

sig Joint, End extends Vertex {}

fact Partition {
	Vertex = Joint + End
}

fact EndProps {
	all e: End |
		(no e.left and e = e.right.left) or
		(no e.right and e = e.left.right)
}

fact JointProps {
	all j: Joint |
		j.left.right = j and
		j.right.left = j and
		j.left != j.right
}

fact Reachability {
	all v: Vertex |
		Vertex - v = v.^left + v.^right and
		v not in v.^left + v.^right
}