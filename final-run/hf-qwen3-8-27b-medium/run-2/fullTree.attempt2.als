sig Node {
  left: Node,
  right: Node
}

fact { all n: Node | #n.left <= 1 && #n.right <= 1 }

fact { all n: Node | n & n.((left + right)+) = none }

fact { all n: Node | #n.~(left + right) <= 1 }

fact { all n: Node | n.left & n.right = none }

fact { all n: Node | (n.left = none && n.right = none) || (n.left != none && n.right != none) }

fact { all n: Node | #(n.(left^*)) = #(n.(right^*)) }