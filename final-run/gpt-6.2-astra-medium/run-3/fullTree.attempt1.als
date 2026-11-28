sig Node {
  left: lone Node,
  right: lone Node
}

fact {
  let child = left + right |
    all n: Node | {
      n not in n.^child
      lone (child.n)
      no (n.left & n.right)
      #(n.*left) = #(n.*right)
    }
}