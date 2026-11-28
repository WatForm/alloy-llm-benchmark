sig Node {
  left: lone Node,
  right: lone Node
}

fact { no (iden & ^(left + right)) }

fact { all n: Node | lone ({ p: Node | p != n and (n in p.left or n in p.right) }) }

fact { all n: Node | no (n.left & n.right) }

fact { all n: Node | (some n.left) <=> (some n.right) }

fact { all n: Node | #(n.*left) = #(n.*right) }