```alloy
signature List = {int}
signature Node = {}
relation header(l: List, n: Node) = l in List and n in Node and l = n
relation link(n: Node, n': Node) = n in Node and n' in Node and n = n'
```