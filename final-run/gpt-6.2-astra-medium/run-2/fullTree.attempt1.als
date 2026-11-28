sig Node {
  left: set Node,
  right: set Node
}

fact {
  let child = left + right | {
    all n: Node | {
      lone n.left
      lone n.right
      n not in n.^child
      lone child.n
      no (n.left & n.right)

      (some n.left) iff (some n.right)
      let leaves = { d: n.*child | no d.child } |
        all a, b: leaves | #((^child).a) = #((^child).b)

      #(n.*left) = #(n.*right)
    }
  }
}